import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../domain/entities/charity_case.dart';
import '../../../domain/entities/impact_summary.dart';
import '../../../domain/usecases/get_cases.dart';
import '../../../domain/usecases/get_impact_summary.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required this._getCases,
    required this._getImpactSummary,
  }) : super(const HomeState());

  final GetCases _getCases;
  final GetImpactSummary _getImpactSummary;

  Future<void> load() async {
    if (state.status == HomeStatus.failure) emit(const HomeState());

    final casesResult = await _getCases(urgentOnly: true);
    final summaryResult = await _getImpactSummary();
    if (isClosed) return;

    switch ((casesResult, summaryResult)) {
      case (Success(value: final cases), Success(value: final summary)):
        emit(
          HomeState(
            status: HomeStatus.loaded,
            summary: summary,
            urgentCases: cases,
          ),
        );
      case (Err(:final failure), _):
        emit(HomeState(status: HomeStatus.failure, failure: failure));
      case (_, Err(:final failure)):
        emit(HomeState(status: HomeStatus.failure, failure: failure));
    }
  }
}