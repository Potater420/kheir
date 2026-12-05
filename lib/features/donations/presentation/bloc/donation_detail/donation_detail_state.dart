part of 'donation_detail_cubit.dart';

enum DonationDetailStatus { loading, loaded, failure }

class DonationDetailState extends Equatable {
  const DonationDetailState({
    this.status = DonationDetailStatus.loading,
    this.donation,
    this.failure,
  });

  final DonationDetailStatus status;
  final Donation? donation;
  final Failure? failure;

  @override
  List<Object?> get props => [status, donation, failure];
}