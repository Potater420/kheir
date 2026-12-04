part of 'cases_cubit.dart';

enum CasesStatus { loading, loaded, failure }

class CasesState extends Equatable {
  const CasesState({
    this.status = CasesStatus.loading,
    this.cases = const [],
    this.category,
    this.query = '',
    this.failure,
  });

  final CasesStatus status;
  final List<CharityCase> cases;

  /// null means "All".
  final CaseCategory? category;
  final String query;
  final Failure? failure;

  @override
  List<Object?> get props => [status, cases, category, query, failure];
}