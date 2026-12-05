import '../../../../core/error/failure_exception.dart';
import '../../../../core/utils/results.dart';
import '../../domain/entities/donation.dart';
import '../../domain/repositories/donations_repository.dart';
import '../datasources/donations_remote_datasource.dart';

class DonationsRepositoryImpl implements DonationsRepository {
  const DonationsRepositoryImpl(this._remote);

  final DonationsRemoteDataSource _remote;

  @override
  Future<Result<Donation>> createDonation(DonationRequest request) async {
    try {
      return Success(await _remote.createDonation(request));
    } on FailureException catch (error) {
      return Err(error.failure);
    }
  }
}