import '../../../../core/utils/results.dart';
import '../entities/donation.dart';
import '../repositories/donations_repository.dart';

class GetDonation {
  const GetDonation(this._repository);

  final DonationsRepository _repository;

  Future<Result<Donation>> call(String id) => _repository.getDonation(id);
}