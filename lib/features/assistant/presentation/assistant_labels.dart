import '../../../core/l10n/generated/app_localizations.dart';
import '../domain/entities/chat.dart';

/// The text of a quick-reply button. For most of them it is also the message
/// that gets sent when it is tapped.
String suggestionLabel(AppLocalizations l10n, ChatSuggestion suggestion) {
  return switch (suggestion) {
    ChatSuggestion.donationStatus => l10n.assistantPromptDonation,
    ChatSuggestion.recommendCase => l10n.assistantPromptRecommend,
    ChatSuggestion.urgentCases => l10n.assistantPromptUrgent,
    ChatSuggestion.healthCases => l10n.assistantPromptHealth,
    ChatSuggestion.contactSupport => l10n.assistantContactSupport,
    ChatSuggestion.signIn => l10n.assistantSignIn,
  };
}