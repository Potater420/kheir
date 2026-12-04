import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../domain/entities/charity_case.dart';
import '../../../domain/usecases/get_case.dart';

part 'case_detail_state.dart';

class CaseDetailCubit extends Cubit<CaseDetailState> {
  CaseDetailCubit({
    required this._getCase,
    required this.caseId,
  }) : super(const CaseDetailState());

  final GetCase _getCase;
  final String caseId;

  Future<void> load() async {
    emit(const CaseDetailState());
    final result = await _getCase(caseId);
    if (isClosed) return;

    switch (result) {
      case Success(:final value):
        emit(CaseDetailState(status: CaseDetailStatus.loaded, item: value));
      case Err(:final failure):
        emit(
          CaseDetailState(status: CaseDetailStatus.failure, failure: failure),
        );
    }
  }
}