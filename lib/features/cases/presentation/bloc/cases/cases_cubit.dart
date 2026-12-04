import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../domain/entities/charity_case.dart';
import '../../../domain/usecases/get_cases.dart';

part 'cases_state.dart';

/// Lives as long as the bottom-navigation shell, so the home chips can set
/// the category and the Cases tab shows it.
class CasesCubit extends Cubit<CasesState> {
  CasesCubit(this._getCases) : super(const CasesState());

  final GetCases _getCases;
  int _requestId = 0;

  /// Loads the list for the current category and search text.
  Future<void> load() async {
    final requestId = ++_requestId;
    emit(
      CasesState(
        cases: state.cases,
        category: state.category,
        query: state.query,
      ),
    );

    final result = await _getCases(
      category: state.category,
      query: state.query,
    );
    // A newer request was started meanwhile, so this answer is out of date.
    if (isClosed || requestId != _requestId) return;

    switch (result) {
      case Success(:final value):
        emit(
          CasesState(
            status: CasesStatus.loaded,
            cases: value,
            category: state.category,
            query: state.query,
          ),
        );
      case Err(:final failure):
        emit(
          CasesState(
            status: CasesStatus.failure,
            category: state.category,
            query: state.query,
            failure: failure,
          ),
        );
    }
  }

  Future<void> setCategory(CaseCategory? category) {
    emit(
      CasesState(cases: state.cases, category: category, query: state.query),
    );
    return load();
  }

  Future<void> setQuery(String query) {
    emit(
      CasesState(cases: state.cases, category: state.category, query: query),
    );
    return load();
  }
}