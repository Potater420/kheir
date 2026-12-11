import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../domain/entities/donation.dart';
import '../../../domain/usecases/get_donations.dart';

part 'donation_history_state.dart';

class DonationHistoryCubit extends Cubit<DonationHistoryState> {
  DonationHistoryCubit(this._getDonations)
      : super(const DonationHistoryState());

  final GetDonations _getDonations;

  Future<void> load() async {
    emit(DonationHistoryState(all: state.all, filter: state.filter));
    final result = await _getDonations();
    if (isClosed) return;

    switch (result) {
      case Success(:final value):
        emit(
          DonationHistoryState(
            status: HistoryStatus.loaded,
            all: value,
            filter: state.filter,
          ),
        );
      case Err(:final failure):
        emit(
          DonationHistoryState(
            status: HistoryStatus.failure,
            filter: state.filter,
            failure: failure,
          ),
        );
    }
  }

  void applyFilter(DonationFilter filter) {
    emit(
      DonationHistoryState(
        status: state.status,
        all: state.all,
        filter: filter,
      ),
    );
  }

  void clearFilters() => applyFilter(const DonationFilter());

  /// How many donations a filter would show, for the "Show" button.
  int countFor(DonationFilter filter) {
    return state.all.where(filter.allows).length;
  }
}