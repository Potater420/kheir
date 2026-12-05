part of 'donation_history_cubit.dart';

enum HistoryStatus { loading, loaded, failure }

class DonationHistoryState extends Equatable {
  const DonationHistoryState({
    this.status = HistoryStatus.loading,
    this.all = const [],
    this.filter,
    this.failure,
  });

  final HistoryStatus status;
  final List<Donation> all;
  final DonationStatus? filter;
  final Failure? failure;

  List<Donation> get visible => filter == null
      ? all
      : all.where((donation) => donation.status == filter).toList();

  List<Donation> get _confirmed =>
      all.where((donation) => donation.status == DonationStatus.confirmed).toList();

  int get confirmedTotal =>
      _confirmed.fold(0, (sum, donation) => sum + donation.amount);

  int get confirmedCount => _confirmed.length;

  @override
  List<Object?> get props => [status, all, filter, failure];
}