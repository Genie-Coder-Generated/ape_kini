import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:measurement/domain/repositories/i_repositories/i_measurement_repository.dart';
import 'package:measurement/applications/data/models/measurement_query.dart';

class GetMeasurement
    implements IEitherUseCase<MeasurementEntity, MeasurementQuery> {
  final IMeasurementRepository _iMeasurementRepository;

  GetMeasurement(this._iMeasurementRepository);

  @override
  Future<Either<IFailure, MeasurementEntity>> call(
          MeasurementQuery params) async =>
      _iMeasurementRepository.getMeasurement(params);
}
