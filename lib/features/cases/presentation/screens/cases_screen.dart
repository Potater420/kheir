import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/localized_messages.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../domain/entities/charity_case.dart';
import '../bloc/cases/cases_cubit.dart';
import '../case_labels.dart';
import '../skeleton_data.dart';
import '../widgets/case_card.dart';
import '../widgets/case_filter_sheet.dart';
import '../widgets/case_widgets.dart';

class CasesScreen extends StatefulWidget {
  const CasesScreen({super.key});

  @override
  State<CasesScreen> createState() => _CasesScreenState();
}

class _CasesScreenState extends State<CasesScreen> {
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  /// Clears the search text and every filter.
  void _clearAll(CasesCubit cubit) {
    _debounce?.cancel();
    _searchController.clear();
    unawaited(cubit.setQuery(''));
    unawaited(cubit.clearFilters());
  }

  Future<void> _openFilters(CasesCubit cubit) async {
    final result = await showCaseFilterSheet(
      context,
      initial: cubit.state.filter,
      countFor: cubit.previewCount,
    );
    if (result != null) await cubit.applyFilter(result);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final cubit = context.read<CasesCubit>();

    OutlineInputBorder searchBorder() => OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.m),
          borderSide: BorderSide(color: scheme.outline),
        );

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.l,
                AppSpacing.xl,
                AppSpacing.l,
              ),
              child: Text(
                l10n.casesTitle,
                style: theme.textTheme.headlineSmall,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  // Wait until the person stops typing before searching.
                  _debounce?.cancel();
                  _debounce = Timer(
                    const Duration(milliseconds: 350),
                    () => unawaited(cubit.setQuery(value)),
                  );
                },
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: l10n.casesSearchHint,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: BlocBuilder<CasesCubit, CasesState>(
                    buildWhen: (previous, current) =>
                        previous.filter != current.filter,
                    builder: (context, state) => IconButton(
                      tooltip: l10n.filtersButton,
                      onPressed: () => unawaited(_openFilters(cubit)),
                      icon: Badge(
                        isLabelVisible: state.filter.isActive,
                        label: Text('${state.filter.activeCount}'),
                        child: const Icon(Icons.tune),
                      ),
                    ),
                  ),
                  filled: true,
                  fillColor: scheme.surface,
                  border: searchBorder(),
                  enabledBorder: searchBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.m),
                    borderSide: BorderSide(color: scheme.primary, width: 2),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            BlocBuilder<CasesCubit, CasesState>(
              buildWhen: (previous, current) =>
                  previous.category != current.category,
              builder: (context, state) {
                final options = <CaseCategory?>[null, ...CaseCategory.values];
                return SizedBox(
                  height: 44,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl,
                    ),
                    itemCount: options.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(width: AppSpacing.s),
                    itemBuilder: (context, index) {
                      final option = options[index];
                      return CategoryChip(
                        label: option == null
                            ? l10n.categoryAll
                            : categoryLabel(l10n, option),
                        selected: option == state.category,
                        onTap: () => unawaited(cubit.setCategory(option)),
                      );
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: AppSpacing.s),
            BlocBuilder<CasesCubit, CasesState>(
              buildWhen: (previous, current) =>
                  previous.status != current.status,
              builder: (context, state) => SizedBox(
                height: 3,
                child: state.status == CasesStatus.loading
                    ? const LinearProgressIndicator(minHeight: 3)
                    : null,
              ),
            ),
            Expanded(
              child: BlocBuilder<CasesCubit, CasesState>(
                builder: (context, state) {
                  if (state.status == CasesStatus.failure) {
                    return ErrorView(
                      failure: state.failure,
                      message: failureMessage(l10n, state.failure!),
                      onRetry: () => unawaited(cubit.load()),
                    );
                  }
                  if (state.cases.isEmpty) {
                    if (state.status == CasesStatus.loading) {
                      // Gray placeholders in the shape of the real cards.
                      return Skeletonizer(
                        child: IgnorePointer(
                          child: ListView(
                            padding: const EdgeInsets.fromLTRB(
                              AppSpacing.xl,
                              AppSpacing.s,
                              AppSpacing.xl,
                              AppSpacing.xxl,
                            ),
                            children: [
                              for (final item in skeletonCases.take(3))
                                Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: AppSpacing.l,
                                  ),
                                  child: CaseCard(item: item, onTap: () {}),
                                ),
                            ],
                          ),
                        ),
                      );
                    }
                    return EmptyView(
                      icon: Icons.inbox_outlined,
                      title: l10n.casesEmptyTitle,
                      message: l10n.casesEmptyMessage,
                      actionLabel: l10n.casesClearFilters,
                      onAction: () => _clearAll(cubit),
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: cubit.load,
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.xl,
                        AppSpacing.s,
                        AppSpacing.xl,
                        AppSpacing.xxl,
                      ),
                      itemCount: state.cases.length + 1,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.l),
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.casesVerifiedCount(state.cases.length),
                                  style: theme.textTheme.titleMedium,
                                ),
                              ),
                              Text(
                                l10n.casesSortUrgent,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.primary,
                                ),
                              ),
                            ],
                          );
                        }
                        final item = state.cases[index - 1];
                        return CaseCard(
                          item: item,
                          onTap: () => unawaited(
                            context.push(AppRoutes.caseDetailPath(item.id)),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}