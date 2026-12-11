part of 'cases_cubit.dart';

enum CasesStatus { loading, loaded, failure }

class CasesState extends Equatable {
  const CasesState({
    this.status = CasesStatus.loading,
    this.cases = const [],
    this.filter = const CaseFilter(),
    this.query = '',
    this.failure,
  });

  final CasesStatus status;
  final List<CharityCase> cases;
  final CaseFilter filter;
  final String query;
  final Failure? failure;

  /// null means "All".
  CaseCategory? get category => filter.category;

  @override
  List<Object?> get props => [status, cases, filter, query, failure];
}