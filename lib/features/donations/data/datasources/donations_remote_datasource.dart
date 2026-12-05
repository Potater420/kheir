import '../../domain/entities/donation.dart';

/// Where donations are sent. Today it is a mock. Later a Dio implementation
/// with a real payment gateway replaces it with one line in the DI container.
abstract interface class DonationsRemoteDataSource {
  Future<Donation> createDonation(DonationRequest request);
}