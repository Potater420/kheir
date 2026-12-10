import '../domain/entities/donation.dart';

/// Made-up donations that the loading skeletons draw their shapes from.
final List<Donation> skeletonDonations = List.generate(
  4,
  (index) => Donation(
    id: 'DN-0000',
    caseId: 'skeleton',
    caseTitle: 'A long case title that fills the line',
    caseCode: 'C-0000',
    amount: 500,
    method: PaymentMethod.card,
    status: DonationStatus.confirmed,
    anonymous: false,
    createdAt: DateTime(2026),
  ),
);