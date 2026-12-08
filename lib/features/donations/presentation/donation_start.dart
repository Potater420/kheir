import '../../cases/domain/entities/charity_case.dart';

/// What opens the donation flow: the case, and optionally an amount that is
/// already chosen (for example by the assistant).
class DonationStart {
  const DonationStart({required this.charityCase, this.amount});

  final CharityCase charityCase;
  final int? amount;
}