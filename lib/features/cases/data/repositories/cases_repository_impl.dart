import '../../../../core/error/failure_exception.dart';
import '../../../../core/utils/results.dart';
import '../../domain/entities/case_filter.dart';
import '../../domain/entities/charity_case.dart';
import '../../domain/entities/impact_summary.dart';
import '../../domain/repositories/cases_repository.dart';
import '../datasources/cases_remote_datasource.dart';

class CasesRepositoryImpl implements CasesRepository {
  const CasesRepositoryImpl(this._remote);

  final CasesRemoteDataSource _remote;

  @override
  Future<Result<List<CharityCase>>> getCases({
    CaseCategory? category,
    String query = '',
    bool urgentOnly = false,
    CaseFunding? funding,
    int? maxRemaining,
  }) {
    return _guard(
      () => _remote.getCases(
        category: category,
        query: query,
        urgentOnly: urgentOnly,
        funding: funding,
        maxRemaining: maxRemaining,
      ),
    );
  }

  @override
  Future<Result<CharityCase>> getCase(String id) {
    return _guard(() => _remote.getCase(id));
  }

  @override
  Future<Result<ImpactSummary>> getImpactSummary() {
    return _guard(_remote.getImpactSummary);
  }

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } on FailureException catch (error) {
      return Err(error.failure);
    }
  }
}