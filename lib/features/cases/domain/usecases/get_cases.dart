import '../../../../core/utils/results.dart';
import '../entities/charity_case.dart';
import '../repositories/cases_repository.dart';

class GetCases {
  const GetCases(this._repository);

  final CasesRepository _repository;

  Future<Result<List<CharityCase>>> call({
    CaseCategory? category,
    String query = '',
    bool urgentOnly = false,
  }) {
    return _repository.getCases(
      category: category,
      query: query,
      urgentOnly: urgentOnly,
    );
  }
}