import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:rider/applications/data/models/rider_delete_data.dart';
import 'package:rider/domain/repositories/i_repositories/i_rider_repository.dart';

class DeleteRider implements IEitherUseCase<bool, RiderDeleteData> {
  final IRiderRepository _iRiderRepository;

  DeleteRider(this._iRiderRepository);

  @override
  Future<Either<IFailure, bool>> call(RiderDeleteData params) async =>
      _iRiderRepository.deleteRider(params);
}
