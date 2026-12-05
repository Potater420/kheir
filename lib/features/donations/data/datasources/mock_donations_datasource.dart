import 'dart:ui';

import '../../../../core/error/failure.dart';
import '../../../../core/error/failure_exception.dart';
import '../../domain/entities/donation.dart';
import 'donations_remote_datasource.dart';

/// A fake payment plus a small in-memory list of donations. A donation made
/// in the flow is added to the list, so it shows up in the history until the
/// app is closed. Case totals do not change.
class MockDonationsDataSource implements DonationsRemoteDataSource {
  const MockDonationsDataSource();

  static int _counter = 2050;
  static List<Donation>? _store;

  List<Donation> get _donations => _store ??= _seed();

  @override
  Future<Donation> createDonation(DonationRequest request) async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    _counter += 1;
    final donation = Donation(
      id: 'DN-$_counter',
      caseId: request.caseId,
      caseTitle: request.caseTitle,
      caseCode: request.caseCode,
      amount: request.amount,
      method: request.method,
      status: request.mockOutcome ?? DonationStatus.confirmed,
      anonymous: request.anonymous,
      createdAt: DateTime.now(),
    );
    _donations.insert(0, donation);
    return donation;
  }

  @override
  Future<List<Donation>> getDonations() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return List.of(_donations)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<Donation> getDonation(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    for (final donation in _donations) {
      if (donation.id == id) return donation;
    }
    throw const FailureException(UnknownFailure());
  }

  List<Donation> _seed() {
    final ar = PlatformDispatcher.instance.locale.languageCode == 'ar';
    String t(String en, String arabic) => ar ? arabic : en;
    final ahmed = t('A better tomorrow for Am Ahmed', 'قلب سليم لعم أحمد');

    return [
      Donation(
        id: 'DN-2048',
        caseId: '1',
        caseTitle: ahmed,
        caseCode: 'C-1024',
        amount: 500,
        method: PaymentMethod.card,
        status: DonationStatus.confirmed,
        anonymous: false,
        createdAt: DateTime(2026, 10, 15, 10, 30),
      ),
      Donation(
        id: 'DN-2049',
        caseId: '1',
        caseTitle: ahmed,
        caseCode: 'C-1024',
        amount: 500,
        method: PaymentMethod.card,
        status: DonationStatus.failed,
        anonymous: false,
        createdAt: DateTime(2026, 10, 15, 10, 40),
      ),
      Donation(
        id: 'DN-2050',
        caseId: '1',
        caseTitle: ahmed,
        caseCode: 'C-1024',
        amount: 500,
        method: PaymentMethod.wallet,
        status: DonationStatus.pending,
        anonymous: false,
        createdAt: DateTime(2026, 10, 15, 10, 45),
      ),
      Donation(
        id: 'DN-1986',
        caseId: '4',
        caseTitle: t(
          'Monthly food boxes for 40 families',
          'كراتين غذاء شهرية لـ40 أسرة',
        ),
        caseCode: 'C-1055',
        amount: 250,
        method: PaymentMethod.fawry,
        status: DonationStatus.refunded,
        anonymous: false,
        createdAt: DateTime(2026, 10, 3, 14),
      ),
    ];
  }
}