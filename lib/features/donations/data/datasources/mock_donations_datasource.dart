import '../../domain/entities/donation.dart';
import 'donations_remote_datasource.dart';

/// A fake payment. It takes a moment, then answers confirmed unless the
/// request asks for another outcome. Case totals do not change.
class MockDonationsDataSource implements DonationsRemoteDataSource {
  const MockDonationsDataSource();

  static int _counter = 2047;

  @override
  Future<Donation> createDonation(DonationRequest request) async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    _counter += 1;
    return Donation(
      id: 'DN-$_counter',
      caseId: request.caseId,
      amount: request.amount,
      method: request.method,
      status: request.mockOutcome ?? DonationStatus.confirmed,
      anonymous: request.anonymous,
      createdAt: DateTime.now(),
    );
  }
}