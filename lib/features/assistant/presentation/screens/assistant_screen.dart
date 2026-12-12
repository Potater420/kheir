import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../auth/presentation/bloc/auth_session/auth_session_cubit.dart';
import '../../../auth/presentation/require_account.dart';
import '../../../cases/domain/entities/charity_case.dart';
import '../../domain/entities/chat.dart';
import '../assistant_labels.dart';
import '../bloc/assistant/assistant_cubit.dart';
import '../bloc/assistant/assistant_state.dart';
import '../widgets/assistant_widgets.dart';
import '../widgets/confirm_donation_sheet.dart';

class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});

  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  String get _userName =>
      context.read<AuthSessionCubit>().state.user?.fullName ?? '';

  bool get _isGuest => !context.read<AuthSessionCubit>().isSignedIn;

  /// Opens the donation confirmation. Guests are asked to sign in first.
  Future<void> _review(CharityCase item, int amount) async {
    final allowed = await requireAccount(
      context,
      returnTo: AppRoutes.assistant,
    );
    if (!allowed || !mounted) return;
    await showConfirmDonationSheet(
      context,
      item: item,
      amount: amount,
      donorName: _userName,
    );
  }

  void _send(String text) {
    unawaited(
      context.read<AssistantCubit>().send(
        text,
        l10n: AppLocalizations.of(context),
        userName: _userName,
        isGuest: _isGuest,
      ),
    );
    _controller.clear();
  }

  void _onSuggestion(ChatSuggestion suggestion) {
    if (suggestion == ChatSuggestion.signIn) {
      unawaited(requireAccount(context, returnTo: AppRoutes.assistant));
      return;
    }
    if (suggestion == ChatSuggestion.contactSupport) {
      unawaited(context.push(AppRoutes.help));
      return;
    }
    _send(suggestionLabel(AppLocalizations.of(context), suggestion));
  }

  Future<void> _confirmClear() async {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<AssistantCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.assistantClearTitle),
        content: Text(l10n.assistantClearMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.assistantCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.assistantClearConfirm),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await cubit.clearCurrent();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      unawaited(
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        ),
      );
    });
  }

  List<Widget> _messageWidgets(ChatMessage message, AssistantState state) {
    if (message.role == ChatRole.user) return [UserBubble(message: message)];

    final widgets = <Widget>[AssistantBubble(message: message)];
    switch (message.kind) {
      case ChatMessageKind.text:
      case ChatMessageKind.outOfScope:
        break;
      case ChatMessageKind.donation:
        final donation = state.donations[message.donationId];
        if (donation != null) {
          widgets.add(DonationStatusCard(donation: donation));
        }
      case ChatMessageKind.cases:
        for (final id in message.caseIds) {
          final item = state.cases[id];
          if (item != null) widgets.add(CaseSuggestionCard(item: item));
        }
        widgets.add(
          Text(
            AppLocalizations.of(context).assistantSuggestionNote,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        );
      case ChatMessageKind.confirmDonation:
        final item = state.cases[message.caseIds.firstOrNull];
        final amount = message.amount;
        if (item != null && amount != null) {
          widgets.add(
            ConfirmDonationCard(
              item: item,
              amount: amount,
              onReview: () => unawaited(_review(item, amount)),
            ),
          );
        }
    }

    if (message.suggestions.isNotEmpty) {
      widgets
        ..add(
          Text(
            AppLocalizations.of(context).assistantCanHelpWith,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        )
        ..add(
          SuggestionList(
            suggestions: message.suggestions,
            onTap: _onSuggestion,
          ),
        );
    }
    if (message.showSafetyNotice) widgets.add(const SafetyNotice());
    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocConsumer<AssistantCubit, AssistantState>(
          listenWhen: (previous, current) =>
              previous.current.messages.length !=
                  current.current.messages.length ||
              previous.isThinking != current.isThinking ||
              previous.rateLimitedUntil != current.rateLimitedUntil,
          listener: (context, state) => _scrollToEnd(),
          builder: (context, state) {
            final messages = state.current.messages;
            final blocked = state.isThinking || state.isRateLimited;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.l,
                    AppSpacing.s,
                    AppSpacing.s,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.assistantTitle,
                              style: theme.textTheme.headlineSmall,
                            ),
                            Text(
                              l10n.assistantSubtitle,
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: l10n.assistantHistoryTitle,
                        onPressed: () =>
                            unawaited(context.push(AppRoutes.assistantHistory)),
                        icon: const Icon(Icons.history, size: 26),
                      ),
                      PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'new') {
                            unawaited(context.read<AssistantCubit>().newChat());
                          } else {
                            unawaited(_confirmClear());
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: 'new',
                            enabled: messages.isNotEmpty,
                            child: Text(l10n.assistantNewChat),
                          ),
                          PopupMenuItem(
                            value: 'clear',
                            enabled: messages.isNotEmpty,
                            child: Text(l10n.assistantClearCurrent),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: messages.isEmpty
                      ? _Welcome(onSuggestion: _onSuggestion)
                      : ListView(
                          controller: _scroll,
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.xl,
                            AppSpacing.s,
                            AppSpacing.xl,
                            AppSpacing.l,
                          ),
                          children: [
                            Center(
                              child: Text(
                                formatDateTime(
                                  context,
                                  messages.first.createdAt,
                                ),
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.l),
                            for (final message in messages) ...[
                              for (final widget in _messageWidgets(
                                message,
                                state,
                              )) ...[
                                widget,
                                const SizedBox(height: AppSpacing.m),
                              ],
                              const SizedBox(height: AppSpacing.s),
                            ],
                            if (state.isThinking) const ThinkingBubble(),
                            if (state.isRateLimited)
                              RateLimitPanel(until: state.rateLimitedUntil!),
                          ],
                        ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(
                    AppSpacing.l,
                    AppSpacing.s,
                    AppSpacing.l,
                    AppSpacing.m,
                  ),
                  padding: const EdgeInsets.all(AppSpacing.s),
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    borderRadius: BorderRadius.circular(AppRadius.l),
                    border: Border.all(color: scheme.outline),
                  ),
                  child: Row(
                    spacing: AppSpacing.s,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          enabled: !blocked,
                          textInputAction: TextInputAction.send,
                          onSubmitted: _send,
                          decoration: InputDecoration(
                            hintText: l10n.assistantInputHint,
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.m,
                            ),
                          ),
                        ),
                      ),
                      Material(
                        color: blocked
                            ? scheme.primary.withValues(alpha: 0.4)
                            : scheme.primary,
                        borderRadius: BorderRadius.circular(AppRadius.m),
                        child: InkWell(
                          onTap: blocked ? null : () => _send(_controller.text),
                          borderRadius: BorderRadius.circular(AppRadius.m),
                          child: SizedBox(
                            width: 48,
                            height: 48,
                            child: Icon(
                              Icons.arrow_upward,
                              color: scheme.onPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The empty chat: a greeting and three things to try.
class _Welcome extends StatelessWidget {
  const _Welcome({required this.onSuggestion});

  final ValueChanged<ChatSuggestion> onSuggestion;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.m,
        children: [
          const SizedBox(height: AppSpacing.xl),
          Center(
            child: Container(
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppRadius.medallion),
              ),
              child: Icon(
                Icons.auto_awesome_outlined,
                size: 52,
                color: scheme.onPrimaryContainer,
              ),
            ),
          ),
          Text(
            l10n.assistantWelcomeHeading,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
          Text(
            l10n.assistantWelcomeSubtitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          SuggestionList(
            suggestions: const [
              ChatSuggestion.donationStatus,
              ChatSuggestion.recommendCase,
              ChatSuggestion.urgentCases,
            ],
            onTap: onSuggestion,
          ),
        ],
      ),
    );
  }
}