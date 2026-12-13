import '../domain/entities/thank_you_message.dart';

/// Made-up messages that the loading skeleton draws its shapes from.
final List<ThankYouMessage> skeletonThanks = List.generate(
  3,
  (index) => ThankYouMessage(
    id: 'skeleton-$index',
    caseId: 'skeleton',
    caseTitle: 'A long case title that fills the line',
    fromName: 'Name Surname',
    role: ThankYouRole.beneficiary,
    message: 'A short thank-you note that runs over a few lines, so the '
        'loading skeleton looks like the real list of messages here.',
    createdAt: DateTime(2026),
    isRead: index > 0,
  ),
);