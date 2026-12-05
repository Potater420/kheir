import '../../../../core/utils/results.dart';
import '../entities/donation.dart';
import '../repositories/donations_repository.dart';

class GetDonations {
  const GetDonations(this._repository);

  final DonationsRepository _repository;

  Future<Result<List<Donation>>> call() => _repository.getDonations();
}