import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:rider/applications/data/models/rider_form_data.dart';
import 'package:rider/domain/repositories/i_repositories/i_rider_repository.dart';

class UpdateRider implements IEitherUseCase<bool, RiderFormData> {
  final IRiderRepository _iRiderRepository;

  UpdateRider(this._iRiderRepository);

  @override
  Future<Either<IFailure, bool>> call(RiderFormData params) async =>
      _iRiderRepository.updateRider(params);
}
