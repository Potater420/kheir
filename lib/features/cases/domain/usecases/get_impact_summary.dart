import '../../../../core/utils/results.dart';
import '../entities/impact_summary.dart';
import '../repositories/cases_repository.dart';

class GetImpactSummary {
  const GetImpactSummary(this._repository);

  final CasesRepository _repository;

  Future<Result<ImpactSummary>> call() => _repository.getImpactSummary();
}