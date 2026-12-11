import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../domain/entities/case_filter.dart';
import '../../../domain/entities/charity_case.dart';
import '../../../domain/usecases/get_cases.dart';

part 'cases_state.dart';

/// Lives as long as the bottom-navigation shell, so the home chips can set
/// the category and the Cases tab shows it.
class CasesCubit extends Cubit<CasesState> {
  CasesCubit(this._getCases) : super(const CasesState());

  final GetCases _getCases;
  int _requestId = 0;

  Future<Result<List<CharityCase>>> _fetch(CaseFilter filter, String query) {
    return _getCases(
      category: filter.category,
      query: query,
      urgentOnly: filter.urgentOnly,
      funding: filter.funding,
      maxRemaining: filter.maxRemaining,
    );
  }

  /// Loads the list for the current filters and search text.
  Future<void> load() async {
    final requestId = ++_requestId;
    emit(
      CasesState(
        cases: state.cases,
        filter: state.filter,
        query: state.query,
      ),
    );

    final result = await _fetch(state.filter, state.query);
    // A newer request was started meanwhile, so this answer is out of date.
    if (isClosed || requestId != _requestId) return;

    switch (result) {
      case Success(:final value):
        emit(
          CasesState(
            status: CasesStatus.loaded,
            cases: value,
            filter: state.filter,
            query: state.query,
          ),
        );
      case Err(:final failure):
        emit(
          CasesState(
            status: CasesStatus.failure,
            filter: state.filter,
            query: state.query,
            failure: failure,
          ),
        );
    }
  }

  Future<void> applyFilter(CaseFilter filter) {
    emit(CasesState(cases: state.cases, filter: filter, query: state.query));
    return load();
  }

  Future<void> setCategory(CaseCategory? category) {
    return applyFilter(
      state.filter.copyWith(
        category: category,
        clearCategory: category == null,
      ),
    );
  }

  Future<void> clearFilters() => applyFilter(const CaseFilter());

  Future<void> setQuery(String query) {
    emit(CasesState(cases: state.cases, filter: state.filter, query: query));
    return load();
  }

  /// How many cases a filter would show, for the "Show N cases" button.
  /// Returns null if it could not be worked out.
  Future<int?> previewCount(CaseFilter filter) async {
    final result = await _fetch(filter, state.query);
    return switch (result) {
      Success(:final value) => value.length,
      Err() => null,
    };
  }
}