import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:measurement/applications/data/models/measurement_delete_data.dart';
import 'package:measurement/domain/repositories/i_repositories/i_measurement_repository.dart';

class DeleteMeasurement implements IEitherUseCase<bool, MeasurementDeleteData> {
  final IMeasurementRepository _iMeasurementRepository;

  DeleteMeasurement(this._iMeasurementRepository);

  @override
  Future<Either<IFailure, bool>> call(MeasurementDeleteData params) async =>
      _iMeasurementRepository.deleteMeasurement(params);
}
