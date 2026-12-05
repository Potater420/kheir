import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../domain/entities/donation.dart';
import '../../../domain/usecases/get_donation.dart';

part 'donation_detail_state.dart';

class DonationDetailCubit extends Cubit<DonationDetailState> {
  DonationDetailCubit({
    required this._getDonation,
    required this.donationId,
  }) : super(const DonationDetailState());

  final GetDonation _getDonation;
  final String donationId;

  Future<void> load() async {
    emit(const DonationDetailState());
    final result = await _getDonation(donationId);
    if (isClosed) return;

    switch (result) {
      case Success(:final value):
        emit(
          DonationDetailState(
            status: DonationDetailStatus.loaded,
            donation: value,
          ),
        );
      case Err(:final failure):
        emit(
          DonationDetailState(
            status: DonationDetailStatus.failure,
            failure: failure,
          ),
        );
    }
  }
}