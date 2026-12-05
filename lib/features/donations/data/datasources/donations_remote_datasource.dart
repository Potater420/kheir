import '../../domain/entities/donation.dart';

/// Where donations are sent and read from. Today it is a mock. Later a Dio
/// implementation with a real payment gateway replaces it in the DI container.
abstract interface class DonationsRemoteDataSource {
  Future<Donation> createDonation(DonationRequest request);

  Future<List<Donation>> getDonations();

  Future<Donation> getDonation(String id);
}