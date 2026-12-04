import '../../../../core/utils/results.dart';
import '../entities/charity_case.dart';
import '../entities/impact_summary.dart';

abstract interface class CasesRepository {
  Future<Result<List<CharityCase>>> getCases({
    CaseCategory? category,
    String query = '',
    bool urgentOnly = false,
  });

  Future<Result<CharityCase>> getCase(String id);

  Future<Result<ImpactSummary>> getImpactSummary();
}