import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:measurement/applications/data/models/measurement_form_data.dart';
import 'package:measurement/applications/data/models/measurement_delete_data.dart';
import 'package:measurement/applications/data/models/measurement_list_query.dart';
import 'package:measurement/applications/data/models/measurement_query.dart';

import '../../entities/measurement_entity.dart';

abstract class IMeasurementRepository {
  Future<Either<IFailure, String>> saveMeasurement(
      MeasurementFormData measurementFormData);
  Future<Either<IFailure, bool>> updateMeasurement(
      MeasurementFormData measurementFormData);
  Future<Either<IFailure, bool>> deleteMeasurement(
      MeasurementDeleteData measurementDeleteData);
  Future<Either<IFailure, MeasurementEntity>> getMeasurement(
      MeasurementQuery measurementQuery);

  Future<Either<IFailure, List<MeasurementEntity>>> getAllMeasurements(
      MeasurementListQuery measurementListQuery);
}
