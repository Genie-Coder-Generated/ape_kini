import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:rider/applications/data/models/rider_form_data.dart';
import 'package:rider/domain/repositories/i_repositories/i_rider_repository.dart';

class SaveRider implements IEitherUseCase<String, RiderFormData> {
  final IRiderRepository _iRiderRepository;

  SaveRider(this._iRiderRepository);

  @override
  Future<Either<IFailure, String>> call(RiderFormData params) async =>
      _iRiderRepository.saveRider(params);
}
