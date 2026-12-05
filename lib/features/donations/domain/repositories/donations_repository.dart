import '../../../../core/utils/results.dart';
import '../entities/donation.dart';

abstract interface class DonationsRepository {
  /// Pays for a donation and returns how it ended: confirmed, failed or
  /// pending.
  Future<Result<Donation>> createDonation(DonationRequest request);
}