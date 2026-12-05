import '../../../../core/utils/results.dart';
import '../entities/donation.dart';

abstract interface class DonationsRepository {
  /// Pays for a donation and returns how it ended.
  Future<Result<Donation>> createDonation(DonationRequest request);

  /// Every donation of the signed-in person, newest first.
  Future<Result<List<Donation>>> getDonations();

  Future<Result<Donation>> getDonation(String id);
}