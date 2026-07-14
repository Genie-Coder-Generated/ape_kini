import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/measurement_entity.dart';
import '../repositories/i_repositories/i_measurement_repository.dart';
import 'package:measurement/applications/data/models/measurement_list_query.dart';

class GetAllMeasurements
    implements IEitherUseCase<List<MeasurementEntity>, MeasurementListQuery> {
  final IMeasurementRepository _iMeasurementRepository;

  GetAllMeasurements(this._iMeasurementRepository);

  @override
  Future<Either<IFailure, List<MeasurementEntity>>> call(
          MeasurementListQuery params) async =>
      _iMeasurementRepository.getAllMeasurements(params);
}
