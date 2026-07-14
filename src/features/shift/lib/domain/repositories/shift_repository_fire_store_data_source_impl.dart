import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:shift/applications/data/models/shift_form_data.dart';
import 'package:shift/applications/data/models/shift_delete_data.dart';
import 'package:shift/applications/data/models/shift_list_query.dart';
import 'package:shift/applications/data/models/shift_query.dart';
import 'package:shift/data/data_sources/fire_store_data_sources/i_data_sources/i_shift_service_fire_store_data_source.dart';

import '../../data/models/shift_model.dart';
import '../entities/shift_entity.dart';
import 'i_repositories/i_shift_repository.dart';

class ShiftRepositoryFireStoreDataSourceImpl implements IShiftRepository {
  ShiftRepositoryFireStoreDataSourceImpl(
      {required this.iShiftServiceFireStoreDataSource});

  final IShiftServiceFireStoreDataSource iShiftServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveShift(
      ShiftFormData shiftFormData) async {
    try {
      ShiftEntity shiftEntity = shiftFormData.shiftEntity;
      final ShiftModel shiftModel = ShiftModel.fromJson(shiftEntity.toJson());

      final String riderId = shiftFormData.riderId;

      final String? shiftId = await iShiftServiceFireStoreDataSource.saveShift(
        shift: shiftModel,
        riderId: riderId,
      );

      if (shiftId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(shiftId);
    } catch (e) {
      debugPrint(
          'ShiftRepositoryFireStoreDataSourceImpl | saveShift | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateShift(
      ShiftFormData shiftFormData) async {
    try {
      ShiftEntity shiftEntity = shiftFormData.shiftEntity;
      final ShiftModel shiftModel = ShiftModel.fromJson(shiftEntity.toJson());

      final String riderId = shiftFormData.riderId;

      bool isUpdated = await iShiftServiceFireStoreDataSource.updateShift(
        shift: shiftModel,
        riderId: riderId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ShiftRepositoryFireStoreDataSourceImpl | updateShift | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteShift(
      ShiftDeleteData shiftDeleteData) async {
    try {
      String shiftId = shiftDeleteData.shiftId;

      String riderId = shiftDeleteData.riderId;

      bool hasDeleted = await iShiftServiceFireStoreDataSource.deleteShift(
        shiftId: shiftId,
        riderId: riderId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ShiftRepositoryFireStoreDataSourceImpl | deleteShift | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ShiftEntity>> getShift(ShiftQuery shiftQuery) async {
    try {
      final String? shiftId = shiftQuery.shiftId;

      final String? riderId = shiftQuery.riderId;

      if (shiftId == null || riderId == null) {
        return const Left<FireStoreDbFailure, ShiftEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ShiftEntity? shift =
          await iShiftServiceFireStoreDataSource.getShift(
        shiftId: shiftId,
        riderId: riderId,
      );

      if (shift == null) {
        return const Left<DbFailure, ShiftEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ShiftEntity>(shift);
    } catch (e) {
      debugPrint(
          'ShiftRepositoryFireStoreDataSourceImpl | getShift | error: $e');
      return const Left<DbFailure, ShiftEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<ShiftEntity>>> getStreamAllShifts(
      ShiftListQuery shiftListQuery) {
    try {
      final String? riderId = shiftListQuery.riderId;

      if (riderId == null) {
        return none();
      }

      return optionOf<Stream<List<ShiftEntity>>>(
          iShiftServiceFireStoreDataSource.getStreamAllShifts(
        riderId: riderId,
      ));
    } catch (e) {
      debugPrint(
          'ShiftRepositoryFireStoreDataSourceImpl | getStreamAllShifts | error: $e');
      return none();
    }
  }
}
