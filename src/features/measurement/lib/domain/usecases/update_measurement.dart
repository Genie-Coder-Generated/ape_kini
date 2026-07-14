import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:measurement/applications/data/models/measurement_form_data.dart';
import 'package:measurement/domain/repositories/i_repositories/i_measurement_repository.dart';

class UpdateMeasurement implements IEitherUseCase<bool, MeasurementFormData> {
  final IMeasurementRepository _iMeasurementRepository;

  UpdateMeasurement(this._iMeasurementRepository);

  @override
  Future<Either<IFailure, bool>> call(MeasurementFormData params) async =>
      _iMeasurementRepository.updateMeasurement(params);
}
