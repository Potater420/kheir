import '../../../../core/utils/results.dart';
import '../entities/charity_case.dart';
import '../repositories/cases_repository.dart';

class GetCase {
  const GetCase(this._repository);

  final CasesRepository _repository;

  Future<Result<CharityCase>> call(String id) => _repository.getCase(id);
}