import '../../../../core/utils/results.dart';
import '../entities/donation.dart';
import '../repositories/donations_repository.dart';

class CreateDonation {
  const CreateDonation(this._repository);

  final DonationsRepository _repository;

  Future<Result<Donation>> call(DonationRequest request) {
    return _repository.createDonation(request);
  }
}