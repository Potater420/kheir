import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_buttons.dart';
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

  DateTime _dayOnly(DateTime date) => DateTime(date.year, date.month, date.day);

  /// 0 = today, 1 = yesterday, 2 = this week, 3 = earlier.
  int _group(DateTime date) {
    final days = _dayOnly(DateTime.now()).difference(_dayOnly(date)).inDays;
    if (days <= 0) return 0;
    if (days == 1) return 1;
    if (days < 7) return 2;
    return 3;
  }

  /// A chat without a topic title shows its first message instead.
  String _titleOf(Conversation chat) {
    if (chat.title.isNotEmpty) return chat.title;
    final first = chat.messages.where((m) => m.role == ChatRole.user);
    return first.isEmpty ? '' : first.first.text;
  }

  bool _matches(Conversation chat, String query) {
    if (query.isEmpty) return true;
    return _titleOf(chat).toLowerCase().contains(query) ||
        chat.messages.any((m) => m.text.toLowerCase().contains(query));
  }

  /// The last message, or the first one that contains the search text.
  String _previewOf(Conversation chat, String query) {
    if (chat.messages.isEmpty) return '';
    if (query.isNotEmpty) {
      for (final message in chat.messages) {
        if (message.text.toLowerCase().contains(query)) return message.text;
      }
    }
    return chat.messages.last.text;
  }

  Future<void> _rename(BuildContext context, Conversation chat) async {
    final cubit = context.read<AssistantCubit>();
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _RenameDialog(initial: _titleOf(chat)),
    );
    if (name != null) await cubit.renameConversation(chat.id, name);
  }

  Future<void> _delete(BuildContext context, Conversation chat) async {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<AssistantCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final removed = await cubit.deleteHistory(chat.id);
    if (removed == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.assistantChatDeleted),
          action: SnackBarAction(
            label: l10n.assistantUndo,
            onPressed: () => unawaited(cubit.restoreHistory(removed)),
          ),
        ),
      );
  }

  Future<void> _confirmDeleteAll(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<AssistantCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.assistantDeleteAllTitle),
        content: Text(l10n.assistantDeleteAllMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.assistantCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.assistantDelete),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await cubit.reset();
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
            final query = _query.trim().toLowerCase();
            final current = state.current;
            final showCurrent = !current.isEmpty && _matches(current, query);
            final past =
                state.history.where((chat) => _matches(chat, query)).toList();
            final hasAnyChat = !current.isEmpty || state.history.isNotEmpty;

            Widget tile(Conversation chat, {required bool isCurrent}) {
              final card = Material(
                color: scheme.surface,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.l),
                  side: BorderSide(
                    color: isCurrent ? scheme.primary : scheme.outline,
                    width: isCurrent ? 1.5 : 1,
                  ),
                ),
                child: InkWell(
                  onTap: () {
                    if (!isCurrent) {
                      unawaited(
                        context
                            .read<AssistantCubit>()
                            .openConversation(chat.id),
                      );
                    }
                    context.pop();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.l),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.m,
                      children: [
                        Icon(
                          Icons.chat_bubble_outline,
                          color: scheme.primary,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: AppSpacing.xs,
                            children: [
                              Row(
                                spacing: AppSpacing.s,
                                children: [
                                  Flexible(
                                    child: Text(
                                      _titleOf(chat),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.titleMedium,
                                    ),
                                  ),
                                  if (isCurrent)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: AppSpacing.s,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: scheme.primary,
                                        borderRadius: BorderRadius.circular(
                                          AppRadius.pill,
                                        ),
                                      ),
                                      child: Text(
                                        l10n.assistantCurrentTag,
                                        style:
                                            theme.textTheme.labelSmall?.copyWith(
                                          color: scheme.onPrimary,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              Text(
                                _previewOf(chat, query),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                _group(chat.updatedAt) == 0
                                    ? formatTime(context, chat.updatedAt)
                                    : formatFullDate(context, chat.updatedAt),
                                style: theme.textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                        PopupMenuButton<String>(
                          padding: EdgeInsets.zero,
                          onSelected: (value) {
                            if (value == 'rename') {
                              unawaited(_rename(context, chat));
                            } else {
                              unawaited(_delete(context, chat));
                            }
                          },
                          itemBuilder: (_) => [
                            PopupMenuItem(
                              value: 'rename',
                              child: Text(l10n.assistantRename),
                            ),
                            if (!isCurrent)
                              PopupMenuItem(
                                value: 'delete',
                                child: Text(l10n.assistantDelete),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );

              if (isCurrent) return card;

              // Swipe either way to delete. "Undo" brings it back.
              final swipe = Container(
                decoration: BoxDecoration(
                  color: scheme.error,
                  borderRadius: BorderRadius.circular(AppRadius.l),
                ),
                alignment: AlignmentDirectional.centerEnd,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                child: Icon(Icons.delete_outline, color: scheme.onError),
              );
              return Dismissible(
                key: ValueKey(chat.id),
                background: swipe,
                secondaryBackground: swipe,
                onDismissed: (_) => unawaited(_delete(context, chat)),
                child: card,
              );
            }

            List<Widget> group(String title, List<Conversation> items) {
              if (items.isEmpty) return const [];
              return [
                Padding(
                  padding: const EdgeInsets.only(
                    top: AppSpacing.l,
                    bottom: AppSpacing.m,
                  ),
                  child: Text(title, style: theme.textTheme.titleMedium),
                ),
                for (final chat in items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.m),
                    child: tile(chat, isCurrent: false),
                  ),
              ];
            }

            if (!hasAnyChat) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xxl),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSpacing.m,
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        size: 56,
                        color: scheme.onSurfaceVariant,
                      ),
                      Text(
                        l10n.assistantHistoryEmpty,
                        style: theme.textTheme.titleLarge,
                      ),
                      Text(
                        l10n.assistantHistoryEmptyMessage,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: AppSpacing.s),
                      SecondaryButton(
                        label: l10n.assistantStartChat,
                        onPressed: context.pop,
                      ),
                    ],
                  ),
                ),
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
                if (showCurrent) ...[
                  const SizedBox(height: AppSpacing.l),
                  tile(current, isCurrent: true),
                ],
                ...group(
                  l10n.notificationsToday,
                  past.where((c) => _group(c.updatedAt) == 0).toList(),
                ),
                ...group(
                  l10n.assistantYesterday,
                  past.where((c) => _group(c.updatedAt) == 1).toList(),
                ),
                ...group(
                  l10n.assistantThisWeek,
                  past.where((c) => _group(c.updatedAt) == 2).toList(),
                ),
                ...group(
                  l10n.notificationsEarlier,
                  past.where((c) => _group(c.updatedAt) == 3).toList(),
                ),
                const SizedBox(height: AppSpacing.l),
                OutlinedButton(
                  onPressed: () => unawaited(_confirmDeleteAll(context)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: scheme.error,
                    side: BorderSide(color: scheme.error),
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.m),
                    ),
                  ),
                  child: Text(l10n.assistantDeleteAll),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The rename dialog. It owns its text controller, so the controller is
/// disposed only when the dialog has fully left the screen.
class _RenameDialog extends StatefulWidget {
  const _RenameDialog({required this.initial});

  final String initial;

  @override
  State<_RenameDialog> createState() => _RenameDialogState();
}

class _RenameDialogState extends State<_RenameDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.assistantRenameTitle),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 40,
        textInputAction: TextInputAction.done,
        onSubmitted: (value) => Navigator.of(context).pop(value),
        decoration: InputDecoration(hintText: l10n.assistantRenameHint),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.assistantCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text),
          child: Text(l10n.assistantSave),
        ),
      ],
    );
  }
}