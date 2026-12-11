part of 'donation_history_cubit.dart';

enum HistoryStatus { loading, loaded, failure }

/// What the donation list is narrowed by: a status and a date range.
class DonationFilter extends Equatable {
  const DonationFilter({this.status, this.from, this.to});

  final DonationStatus? status;
  final DateTime? from;
  final DateTime? to;

  int get activeCount =>
      (status != null ? 1 : 0) + (from != null ? 1 : 0) + (to != null ? 1 : 0);

  bool get isActive => activeCount > 0;

  DonationFilter copyWith({
    DonationStatus? status,
    bool clearStatus = false,
    DateTime? from,
    bool clearFrom = false,
    DateTime? to,
    bool clearTo = false,
  }) {
    return DonationFilter(
      status: clearStatus ? null : (status ?? this.status),
      from: clearFrom ? null : (from ?? this.from),
      to: clearTo ? null : (to ?? this.to),
    );
  }

  /// Whether a donation passes the filter. The range includes both days.
  bool allows(Donation donation) {
    if (status != null && donation.status != status) return false;
    if (from != null) {
      final start = DateTime(from!.year, from!.month, from!.day);
      if (donation.createdAt.isBefore(start)) return false;
    }
    if (to != null) {
      final end = DateTime(to!.year, to!.month, to!.day + 1);
      if (!donation.createdAt.isBefore(end)) return false;
    }
    return true;
  }

  @override
  List<Object?> get props => [status, from, to];
}

class DonationHistoryState extends Equatable {
  const DonationHistoryState({
    this.status = HistoryStatus.loading,
    this.all = const [],
    this.filter = const DonationFilter(),
    this.failure,
  });

  final HistoryStatus status;
  final List<Donation> all;
  final DonationFilter filter;
  final Failure? failure;

  List<Donation> get visible => all.where(filter.allows).toList();

  List<Donation> get _confirmed => all
      .where((donation) => donation.status == DonationStatus.confirmed)
      .toList();

  int get confirmedTotal =>
      _confirmed.fold(0, (sum, donation) => sum + donation.amount);

  int get confirmedCount => _confirmed.length;

  @override
  List<Object?> get props => [status, all, filter, failure];
}