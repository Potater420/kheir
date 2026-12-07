import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/results.dart';
import '../../../../cases/domain/entities/impact_summary.dart';
import '../../../../cases/domain/usecases/get_impact_summary.dart';

part 'profile_state.dart';

/// Loads the numbers shown on the profile tab.
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._getImpactSummary) : super(const ProfileState());

  final GetImpactSummary _getImpactSummary;

  Future<void> load() async {
    final result = await _getImpactSummary();
    if (isClosed) return;
    // If it fails, the stat tiles simply stay hidden.
    if (result case Success(:final value)) {
      emit(ProfileState(summary: value));
    }
  }
}