import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../../core/l10n/generated/app_localizations.dart';
import '../../../../../core/utils/results.dart';
import '../../../../cases/domain/entities/charity_case.dart';
import '../../../../cases/domain/usecases/get_case.dart';
import '../../../../cases/domain/usecases/get_cases.dart';
import '../../../../donations/domain/entities/donation.dart';
import '../../../../donations/domain/usecases/get_donations.dart';
import '../../../domain/entities/assistant_intent.dart';
import '../../../domain/entities/chat.dart';
import '../../../domain/usecases/assistant_usecases.dart';
import 'assistant_state.dart';

/// One instance for the whole app (registered in the DI container), because
/// the chat tab and the history screen share it.
class AssistantCubit extends Cubit<AssistantState> {
  AssistantCubit({
    required this._interpret,
    required this._loadConversations,
    required this._saveConversations,
    required this._getCases,
    required this._getCase,
    required this._getDonations,
  }) : super(AssistantState(current: Conversation.empty()));

  final InterpretMessage _interpret;
  final LoadConversations _loadConversations;
  final SaveConversations _saveConversations;
  final GetCases _getCases;
  final GetCase _getCase;
  final GetDonations _getDonations;

  /// At most this many messages in the time window, then a short pause.
  static const _maxMessages = 5;
  static const _window = Duration(minutes: 1);

  final List<DateTime> _sentAt = [];
  Timer? _rateTimer;

  // ---------------------------------------------------------------- chats

  /// Loads the saved chats. The tab always opens on a new, empty chat.
  Future<void> init() async {
    final result = await _loadConversations();
    if (isClosed) return;
    if (result case Success(:final value)) {
      final history = [...value]
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      emit(state.copyWith(history: history));
    }
  }

  /// Forgets every chat on this phone (sign out, or "delete all chats").
  Future<void> reset() async {
    _rateTimer?.cancel();
    _sentAt.clear();
    emit(AssistantState(current: Conversation.empty()));
    await _saveConversations(const []);
  }

  Future<void> newChat() async {
    _rateTimer?.cancel();
    _sentAt.clear();
    emit(
      AssistantState(
        current: Conversation.empty(),
        history: _historyWithCurrent(),
        cases: state.cases,
        donations: state.donations,
      ),
    );
    await _persist();
  }

  /// Discards the chat on screen.
  Future<void> clearCurrent() async {
    _rateTimer?.cancel();
    _sentAt.clear();
    emit(
      AssistantState(
        current: Conversation.empty(),
        history: state.history,
        cases: state.cases,
        donations: state.donations,
      ),
    );
    await _persist();
  }

  /// Deletes a saved chat and returns it, so the screen can offer "Undo".
  Future<Conversation?> deleteHistory(String id) async {
    final removed = state.history.where((item) => item.id == id).firstOrNull;
    if (removed == null) return null;
    emit(
      state.copyWith(
        history: state.history.where((item) => item.id != id).toList(),
      ),
    );
    await _persist();
    return removed;
  }

  Future<void> restoreHistory(Conversation conversation) async {
    final history = [...state.history, conversation]
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    emit(state.copyWith(history: history));
    await _persist();
  }

  Future<void> renameConversation(String id, String title) async {
    final name = title.trim();
    if (name.isEmpty) return;
    if (id == state.current.id) {
      emit(state.copyWith(current: state.current.copyWith(title: name)));
    } else {
      emit(
        state.copyWith(
          history: [
            for (final item in state.history)
              item.id == id ? item.copyWith(title: name) : item,
          ],
        ),
      );
    }
    await _persist();
  }

  Future<void> openConversation(String id) async {
    final chosen = state.history.where((item) => item.id == id).firstOrNull;
    if (chosen == null) return;
    emit(
      AssistantState(
        current: chosen,
        history: _historyWithCurrent()..removeWhere((item) => item.id == id),
        cases: state.cases,
        donations: state.donations,
      ),
    );
    await _hydrate(chosen.messages);
    await _persist();
  }

  List<Conversation> _historyWithCurrent() {
    return [if (!state.current.isEmpty) state.current, ...state.history];
  }

  Future<void> _persist() async {
    await _saveConversations(_historyWithCurrent());
  }

  /// Loads the cases and donations that saved cards point to.
  Future<void> _hydrate(List<ChatMessage> messages) async {
    final cases = {...state.cases};
    final donations = {...state.donations};

    final missingCases = {
      for (final message in messages)
        for (final id in message.caseIds)
          if (!cases.containsKey(id)) id,
    };
    for (final id in missingCases) {
      if (await _getCase(id) case Success(:final value)) cases[id] = value;
    }

    final needsDonations = messages.any(
      (message) =>
          message.donationId != null &&
          !donations.containsKey(message.donationId),
    );
    if (needsDonations) {
      if (await _getDonations() case Success(:final value)) {
        for (final donation in value) {
          donations[donation.id] = donation;
        }
      }
    }
    if (isClosed) return;
    emit(state.copyWith(cases: cases, donations: donations));
  }

  // ------------------------------------------------------------- sending

  Future<void> send(
    String text, {
    required AppLocalizations l10n,
    required String userName,
    bool isGuest = false,
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || state.isThinking || state.isRateLimited) return;

    final now = DateTime.now();
    _sentAt
      ..removeWhere((time) => now.difference(time) > _window)
      ..add(now);
    _append(_message(ChatRole.user, trimmed));

    // Too many messages: pause until the oldest one leaves the window.
    if (_sentAt.length > _maxMessages) {
      final until = _sentAt.first.add(_window);
      emit(state.copyWith(rateLimitedUntil: until));
      _rateTimer?.cancel();
      _rateTimer = Timer(until.difference(now), () {
        _sentAt.clear();
        if (!isClosed) emit(state.copyWith(clearRateLimit: true));
      });
      await _persist();
      return;
    }

    emit(state.copyWith(isThinking: true));
    final intent = await _interpret(trimmed);
    // Makes the fake assistant feel like it is thinking.
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (isClosed) return;

    final firstName = userName.trim().split(' ').first;
    final replies = await _reply(intent, l10n, firstName, isGuest: isGuest);
    replies.forEach(_append);
    _setTitleIfEmpty(_topicTitle(intent, replies, l10n));
    emit(state.copyWith(isThinking: false));
    await _persist();
  }

  /// A short topic like "Donation DN-2048". Chats the person renamed keep
  /// their name, because they already have a title.
  String? _topicTitle(
    Result<AssistantIntent> result,
    List<ChatMessage> replies,
    AppLocalizations l10n,
  ) {
    final intent = switch (result) {
      Success(:final value) => value,
      Err() => null,
    };
    if (intent == null) return null;
    final reply = replies.firstOrNull;
    return switch (intent.type) {
      AssistantIntentType.donationStatus => reply?.donationId == null
          ? null
          : l10n.assistantTopicDonation(reply!.donationId!),
      AssistantIntentType.recommendCase => l10n.assistantTopicRecommend,
      AssistantIntentType.urgentCases => l10n.assistantTopicUrgent,
      AssistantIntentType.healthCases => l10n.assistantTopicHealth,
      AssistantIntentType.confirmDonation => reply?.amount == null
          ? null
          : l10n.assistantTopicDonate(_egp(l10n, reply!.amount!)),
      AssistantIntentType.volunteer => l10n.assistantTopicVolunteer,
      AssistantIntentType.medical => l10n.assistantTopicMedical,
      AssistantIntentType.greeting || AssistantIntentType.unknown => null,
    };
  }

  void _setTitleIfEmpty(String? title) {
    if (title == null || state.current.title.isNotEmpty) return;
    emit(state.copyWith(current: state.current.copyWith(title: title)));
  }

  Future<List<ChatMessage>> _reply(
    Result<AssistantIntent> result,
    AppLocalizations l10n,
    String name, {
    bool isGuest = false,
  }) async {
    final intent = switch (result) {
      Success(:final value) => value,
      Err() => null,
    };
    if (intent == null) {
      return [_message(ChatRole.assistant, l10n.assistantError)];
    }

    switch (intent.type) {
      case AssistantIntentType.greeting:
        return [
          _message(
            ChatRole.assistant,
            l10n.assistantGreeting(name),
            suggestions: const [
              ChatSuggestion.donationStatus,
              ChatSuggestion.recommendCase,
              ChatSuggestion.urgentCases,
            ],
          ),
        ];

      case AssistantIntentType.donationStatus:
        if (isGuest) {
          return [
            _message(
              ChatRole.assistant,
              l10n.assistantGuestDonation,
              kind: ChatMessageKind.outOfScope,
              suggestions: const [
                ChatSuggestion.signIn,
                ChatSuggestion.recommendCase,
                ChatSuggestion.urgentCases,
              ],
            ),
          ];
        }
        final donations = await _getDonations();
        final latest = switch (donations) {
          Success(:final value) => value.firstOrNull,
          Err() => null,
        };
        if (latest == null) {
          return [
            _message(
              ChatRole.assistant,
              l10n.assistantNoDonations,
              suggestions: const [ChatSuggestion.recommendCase],
            ),
          ];
        }
        emit(
          state.copyWith(donations: {...state.donations, latest.id: latest}),
        );
        final amount = _egp(l10n, latest.amount);
        final text = switch (latest.status) {
          DonationStatus.confirmed =>
            l10n.assistantDonationConfirmed(name, amount, latest.caseTitle),
          DonationStatus.pending =>
            l10n.assistantDonationPending(amount, latest.caseTitle),
          DonationStatus.failed =>
            l10n.assistantDonationFailed(amount, latest.caseTitle),
          DonationStatus.refunded =>
            l10n.assistantDonationRefunded(amount, latest.caseTitle),
        };
        return [
          _message(
            ChatRole.assistant,
            text,
            kind: ChatMessageKind.donation,
            donationId: latest.id,
          ),
        ];

      case AssistantIntentType.recommendCase:
        return _caseReply(
          await _getCases(urgentOnly: true),
          limit: 1,
          intro: (item) =>
              l10n.assistantRecommend(item.title, _egp(l10n, item.remaining)),
          l10n: l10n,
        );

      case AssistantIntentType.urgentCases:
        return _caseReply(
          await _getCases(urgentOnly: true),
          limit: 2,
          intro: (_) => l10n.assistantUrgentIntro,
          l10n: l10n,
        );

      case AssistantIntentType.healthCases:
        return _caseReply(
          await _getCases(category: CaseCategory.health),
          limit: 2,
          intro: (_) => l10n.assistantHealthIntro,
          l10n: l10n,
        );

      case AssistantIntentType.confirmDonation:
        final cases = await _getCases(urgentOnly: true);
        final item = switch (cases) {
          Success(:final value) => value.firstOrNull,
          Err() => null,
        };
        if (item == null) {
          return [_message(ChatRole.assistant, l10n.assistantNoCases)];
        }
        emit(state.copyWith(cases: {...state.cases, item.id: item}));
        final requested = intent.amount ?? 500;
        final amount = requested > item.remaining ? item.remaining : requested;
        return [
          _message(
            ChatRole.assistant,
            l10n.assistantConfirmIntro(_egp(l10n, amount), item.title),
            kind: ChatMessageKind.confirmDonation,
            caseIds: [item.id],
            amount: amount,
          ),
        ];

      case AssistantIntentType.volunteer:
        return [
          _message(
            ChatRole.assistant,
            l10n.assistantVolunteerSoon,
            kind: ChatMessageKind.outOfScope,
            suggestions: const [
              ChatSuggestion.recommendCase,
              ChatSuggestion.donationStatus,
              ChatSuggestion.contactSupport,
            ],
          ),
        ];

      case AssistantIntentType.medical:
        return [
          _message(
            ChatRole.assistant,
            l10n.assistantMedical,
            kind: ChatMessageKind.outOfScope,
            showSafetyNotice: true,
            suggestions: const [
              ChatSuggestion.healthCases,
              ChatSuggestion.donationStatus,
              ChatSuggestion.contactSupport,
            ],
          ),
        ];

      case AssistantIntentType.unknown:
        return [
          _message(
            ChatRole.assistant,
            l10n.assistantUnknown,
            kind: ChatMessageKind.outOfScope,
            suggestions: const [
              ChatSuggestion.recommendCase,
              ChatSuggestion.donationStatus,
              ChatSuggestion.contactSupport,
            ],
          ),
        ];
    }
  }

  List<ChatMessage> _caseReply(
    Result<List<CharityCase>> result, {
    required int limit,
    required String Function(CharityCase first) intro,
    required AppLocalizations l10n,
  }) {
    final found = switch (result) {
      Success(:final value) => value.take(limit).toList(),
      Err() => <CharityCase>[],
    };
    if (found.isEmpty) {
      return [_message(ChatRole.assistant, l10n.assistantNoCases)];
    }
    emit(
      state.copyWith(
        cases: {...state.cases, for (final item in found) item.id: item},
      ),
    );
    return [
      _message(
        ChatRole.assistant,
        intro(found.first),
        kind: ChatMessageKind.cases,
        caseIds: [for (final item in found) item.id],
      ),
    ];
  }

  // ------------------------------------------------------------- helpers

  ChatMessage _message(
    ChatRole role,
    String text, {
    ChatMessageKind kind = ChatMessageKind.text,
    List<String> caseIds = const [],
    String? donationId,
    int? amount,
    List<ChatSuggestion> suggestions = const [],
    bool showSafetyNotice = false,
  }) {
    final now = DateTime.now();
    return ChatMessage(
      id: '${now.microsecondsSinceEpoch}',
      role: role,
      text: text,
      createdAt: now,
      kind: kind,
      caseIds: caseIds,
      donationId: donationId,
      amount: amount,
      suggestions: suggestions,
      showSafetyNotice: showSafetyNotice,
    );
  }

  void _append(ChatMessage message) {
    final current = state.current;
    emit(
      state.copyWith(
        current: current.copyWith(
          messages: [...current.messages, message],
          updatedAt: message.createdAt,
        ),
      ),
    );
  }

  String _egp(AppLocalizations l10n, int amount) {
    return l10n.amountEgp(NumberFormat('#,###', 'en').format(amount));
  }

  @override
  Future<void> close() {
    _rateTimer?.cancel();
    return super.close();
  }
}