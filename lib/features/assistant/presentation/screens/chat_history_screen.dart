import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/chat.dart';
import '../bloc/assistant/assistant_cubit.dart';
import '../bloc/assistant/assistant_state.dart';

class ChatHistoryScreen extends StatefulWidget {
  const ChatHistoryScreen({super.key});

  @override
  State<ChatHistoryScreen> createState() => _ChatHistoryScreenState();
}

class _ChatHistoryScreenState extends State<ChatHistoryScreen> {
  String _query = '';

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  Future<void> _confirmClear(BuildContext context) async {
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.assistantHistoryTitle),
        centerTitle: false,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      bottomNavigationBar: BottomActionBar(
        child: PrimaryButton(
          label: l10n.assistantNewChat,
          onPressed: () {
            unawaited(context.read<AssistantCubit>().newChat());
            context.pop();
          },
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<AssistantCubit, AssistantState>(
          builder: (context, state) {
            final all = [
              if (!state.current.isEmpty) state.current,
              ...state.history,
            ];
            final query = _query.trim().toLowerCase();
            final chats = query.isEmpty
                ? all
                : all
                    .where((chat) => chat.title.toLowerCase().contains(query))
                    .toList();
            final today = chats.where((c) => _isToday(c.updatedAt)).toList();
            final earlier =
                chats.where((c) => !_isToday(c.updatedAt)).toList();

            Widget section(String title, List<Conversation> items) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.m,
                children: [
                  Text(title, style: theme.textTheme.titleLarge),
                  Material(
                    color: scheme.surface,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.l),
                      side: BorderSide(color: scheme.outline),
                    ),
                    child: Column(
                      children: [
                        for (final chat in items)
                          ListTile(
                            leading: Icon(
                              Icons.chat_bubble_outline,
                              color: scheme.primary,
                            ),
                            title: Text(
                              chat.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              l10n.assistantHistoryMeta(
                                _isToday(chat.updatedAt)
                                    ? formatTime(context, chat.updatedAt)
                                    : formatFullDate(context, chat.updatedAt),
                                chat.messages.length,
                              ),
                            ),
                            trailing: IconButton(
                              tooltip: l10n.notificationsDismiss,
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: chat.id == state.current.id
                                  ? null
                                  : () => unawaited(
                                        context
                                            .read<AssistantCubit>()
                                            .deleteHistory(chat.id),
                                      ),
                            ),
                            onTap: () {
                              if (chat.id != state.current.id) {
                                unawaited(
                                  context
                                      .read<AssistantCubit>()
                                      .openConversation(chat.id),
                                );
                              }
                              context.pop();
                            },
                          ),
                      ],
                    ),
                  ),
                ],
              );
            }

            return ListView(
              padding: const EdgeInsets.all(AppSpacing.xl),
              children: [
                TextField(
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: l10n.assistantHistorySearch,
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: scheme.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.m),
                      borderSide: BorderSide(color: scheme.outline),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.m),
                      borderSide: BorderSide(color: scheme.outline),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.l),
                if (chats.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xxl),
                    child: Center(
                      child: Text(
                        l10n.assistantHistoryEmpty,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                  ),
                if (today.isNotEmpty) section(l10n.notificationsToday, today),
                if (today.isNotEmpty && earlier.isNotEmpty)
                  const SizedBox(height: AppSpacing.l),
                if (earlier.isNotEmpty)
                  section(l10n.notificationsEarlier, earlier),
                const SizedBox(height: AppSpacing.l),
                OutlinedButton(
                  onPressed: state.current.isEmpty
                      ? null
                      : () => unawaited(_confirmClear(context)),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.m),
                    ),
                  ),
                  child: Text(l10n.assistantClearCurrent),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}