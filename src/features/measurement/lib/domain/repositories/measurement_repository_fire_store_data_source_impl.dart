import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:measurement/applications/data/models/measurement_form_data.dart';
import 'package:measurement/applications/data/models/measurement_delete_data.dart';
import 'package:measurement/applications/data/models/measurement_list_query.dart';
import 'package:measurement/applications/data/models/measurement_query.dart';
import 'package:measurement/data/data_sources/fire_store_data_sources/i_data_sources/i_measurement_service_fire_store_data_source.dart';

import '../../data/models/measurement_model.dart';
import '../entities/measurement_entity.dart';
import 'i_repositories/i_measurement_repository.dart';

class MeasurementRepositoryFireStoreDataSourceImpl
    implements IMeasurementRepository {
  MeasurementRepositoryFireStoreDataSourceImpl(
      {required this.iMeasurementServiceFireStoreDataSource});

  final IMeasurementServiceFireStoreDataSource
      iMeasurementServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveMeasurement(
      MeasurementFormData measurementFormData) async {
    try {
      MeasurementEntity measurementEntity =
          measurementFormData.measurementEntity;
      final MeasurementModel measurementModel =
          MeasurementModel.fromJson(measurementEntity.toJson());

      final String? measurementId =
          await iMeasurementServiceFireStoreDataSource.saveMeasurement(
        measurement: measurementModel,
      );

      if (measurementId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(measurementId);
    } catch (e) {
      debugPrint(
          'MeasurementRepositoryFireStoreDataSourceImpl | saveMeasurement | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateMeasurement(
      MeasurementFormData measurementFormData) async {
    try {
      MeasurementEntity measurementEntity =
          measurementFormData.measurementEntity;
      final MeasurementModel measurementModel =
          MeasurementModel.fromJson(measurementEntity.toJson());

      bool isUpdated =
          await iMeasurementServiceFireStoreDataSource.updateMeasurement(
        measurement: measurementModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'MeasurementRepositoryFireStoreDataSourceImpl | updateMeasurement | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteMeasurement(
      MeasurementDeleteData measurementDeleteData) async {
    try {
      String measurementId = measurementDeleteData.measurementId;

      bool hasDeleted =
          await iMeasurementServiceFireStoreDataSource.deleteMeasurement(
        measurementId: measurementId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'MeasurementRepositoryFireStoreDataSourceImpl | deleteMeasurement | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, MeasurementEntity>> getMeasurement(
      MeasurementQuery measurementQuery) async {
    try {
      final String? measurementId = measurementQuery.measurementId;

      if (measurementId == null) {
        return const Left<FireStoreDbFailure, MeasurementEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final MeasurementEntity? measurement =
          await iMeasurementServiceFireStoreDataSource.getMeasurement(
        measurementId: measurementId,
      );

      if (measurement == null) {
        return const Left<DbFailure, MeasurementEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, MeasurementEntity>(measurement);
    } catch (e) {
      debugPrint(
          'MeasurementRepositoryFireStoreDataSourceImpl | getMeasurement | error: $e');
      return const Left<DbFailure, MeasurementEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<MeasurementEntity>>> getAllMeasurements(
      MeasurementListQuery measurementListQuery) async {
    try {
      final List<MeasurementEntity>? allMeasurements =
          await iMeasurementServiceFireStoreDataSource.getAllMeasurements();

      if (allMeasurements != null) {
        return Right<IFailure, List<MeasurementEntity>>(allMeasurements);
      }

      return const Left<DbFailure, List<MeasurementEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'MeasurementRepositoryFireStoreDataSourceImpl | getAllMeasurements | error: $e');
      return const Left<DbFailure, List<MeasurementEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
