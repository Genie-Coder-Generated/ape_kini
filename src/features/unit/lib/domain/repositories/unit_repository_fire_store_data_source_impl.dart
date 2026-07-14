import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:unit/applications/data/models/unit_form_data.dart';
import 'package:unit/applications/data/models/unit_delete_data.dart';
import 'package:unit/applications/data/models/unit_list_query.dart';
import 'package:unit/applications/data/models/unit_query.dart';
import 'package:unit/data/data_sources/fire_store_data_sources/i_data_sources/i_unit_service_fire_store_data_source.dart';

import '../../data/models/unit_model.dart';
import '../entities/unit_entity.dart';
import 'i_repositories/i_unit_repository.dart';

class UnitRepositoryFireStoreDataSourceImpl implements IUnitRepository {
  UnitRepositoryFireStoreDataSourceImpl(
      {required this.iUnitServiceFireStoreDataSource});

  final IUnitServiceFireStoreDataSource iUnitServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveUnit(UnitFormData unitFormData) async {
    try {
      UnitEntity unitEntity = unitFormData.unitEntity;
      final UnitModel unitModel = UnitModel.fromJson(unitEntity.toJson());

      final String measurementId = unitFormData.measurementId;

      final String? unitId = await iUnitServiceFireStoreDataSource.saveUnit(
        unit: unitModel,
        measurementId: measurementId,
      );

      if (unitId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(unitId);
    } catch (e) {
      debugPrint(
          'UnitRepositoryFireStoreDataSourceImpl | saveUnit | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateUnit(UnitFormData unitFormData) async {
    try {
      UnitEntity unitEntity = unitFormData.unitEntity;
      final UnitModel unitModel = UnitModel.fromJson(unitEntity.toJson());

      final String measurementId = unitFormData.measurementId;

      bool isUpdated = await iUnitServiceFireStoreDataSource.updateUnit(
        unit: unitModel,
        measurementId: measurementId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'UnitRepositoryFireStoreDataSourceImpl | updateUnit | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteUnit(
      UnitDeleteData unitDeleteData) async {
    try {
      String unitId = unitDeleteData.unitId;

      String measurementId = unitDeleteData.measurementId;

      bool hasDeleted = await iUnitServiceFireStoreDataSource.deleteUnit(
        unitId: unitId,
        measurementId: measurementId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'UnitRepositoryFireStoreDataSourceImpl | deleteUnit | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, UnitEntity>> getUnit(UnitQuery unitQuery) async {
    try {
      final String? unitId = unitQuery.unitId;

      final String? measurementId = unitQuery.measurementId;

      if (unitId == null || measurementId == null) {
        return const Left<FireStoreDbFailure, UnitEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final UnitEntity? unit = await iUnitServiceFireStoreDataSource.getUnit(
        unitId: unitId,
        measurementId: measurementId,
      );

      if (unit == null) {
        return const Left<DbFailure, UnitEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, UnitEntity>(unit);
    } catch (e) {
      debugPrint('UnitRepositoryFireStoreDataSourceImpl | getUnit | error: $e');
      return const Left<DbFailure, UnitEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<UnitEntity>>> getAllUnits(
      UnitListQuery unitListQuery) async {
    try {
      final String? measurementId = unitListQuery.measurementId;

      if (measurementId == null) {
        return const Left<FireStoreDbFailure, List<UnitEntity>>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }

      final List<UnitEntity>? allUnits =
          await iUnitServiceFireStoreDataSource.getAllUnits(
        measurementId: measurementId,
      );

      if (allUnits != null) {
        return Right<IFailure, List<UnitEntity>>(allUnits);
      }

      return const Left<DbFailure, List<UnitEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'UnitRepositoryFireStoreDataSourceImpl | getAllUnits | error: $e');
      return const Left<DbFailure, List<UnitEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
