import '../../../../core/error/failure_exception.dart';
import '../../../../core/utils/results.dart';
import '../../domain/entities/donation.dart';
import '../../domain/repositories/donations_repository.dart';
import '../datasources/donations_remote_datasource.dart';

class DonationsRepositoryImpl implements DonationsRepository {
  const DonationsRepositoryImpl(this._remote);

  final DonationsRemoteDataSource _remote;

  @override
  Future<Result<Donation>> createDonation(DonationRequest request) {
    return _guard(() => _remote.createDonation(request));
  }

  @override
  Future<Result<List<Donation>>> getDonations() {
    return _guard(_remote.getDonations);
  }

  @override
  Future<Result<Donation>> getDonation(String id) {
    return _guard(() => _remote.getDonation(id));
  }

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } on FailureException catch (error) {
      return Err(error.failure);
    }
  }
}