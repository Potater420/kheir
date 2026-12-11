import '../../domain/entities/case_filter.dart';
import '../../domain/entities/charity_case.dart';
import '../../domain/entities/impact_summary.dart';

/// Where cases come from. Today it is mock data. In Phase 8 a Dio
/// implementation replaces it with one line in the DI container.
/// Implementations throw a FailureException on errors.
abstract interface class CasesRemoteDataSource {
  Future<List<CharityCase>> getCases({
    CaseCategory? category,
    String query = '',
    bool urgentOnly = false,
    CaseFunding? funding,
    int? maxRemaining,
  });

  Future<CharityCase> getCase(String id);

  Future<ImpactSummary> getImpactSummary();
}