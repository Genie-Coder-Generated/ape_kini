import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:attendance/applications/data/models/attendance_form_data.dart';
import 'package:attendance/applications/data/models/attendance_delete_data.dart';
import 'package:attendance/applications/data/models/attendance_list_query.dart';
import 'package:attendance/applications/data/models/attendance_query.dart';
import 'package:attendance/data/data_sources/fire_store_data_sources/i_data_sources/i_attendance_service_fire_store_data_source.dart';

import '../../data/models/attendance_model.dart';
import '../entities/attendance_entity.dart';
import 'i_repositories/i_attendance_repository.dart';

import 'package:auth/auth.dart';

class AttendanceRepositoryFireStoreDataSourceImpl
    implements IAttendanceRepository {
  AttendanceRepositoryFireStoreDataSourceImpl(
      {required this.iAuthStateServiceFirebaseAuthDataSource,
      required this.iAttendanceServiceFireStoreDataSource});

  final IAttendanceServiceFireStoreDataSource
      iAttendanceServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> saveAttendance(
      AttendanceFormData attendanceFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      AttendanceEntity attendanceEntity = attendanceFormData.attendanceEntity;
      final AttendanceModel attendanceModel =
          AttendanceModel.fromJson(attendanceEntity.toJson());

      final String shopId = attendanceFormData.shopId;

      final String? attendanceId =
          await iAttendanceServiceFireStoreDataSource.saveAttendance(
        attendance: attendanceModel,
        shopId: shopId,
        userId: userId,
      );

      if (attendanceId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(attendanceId);
    } catch (e) {
      debugPrint(
          'AttendanceRepositoryFireStoreDataSourceImpl | saveAttendance | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateAttendance(
      AttendanceFormData attendanceFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      AttendanceEntity attendanceEntity = attendanceFormData.attendanceEntity;
      final AttendanceModel attendanceModel =
          AttendanceModel.fromJson(attendanceEntity.toJson());

      final String shopId = attendanceFormData.shopId;

      bool isUpdated =
          await iAttendanceServiceFireStoreDataSource.updateAttendance(
        attendance: attendanceModel,
        shopId: shopId,
        userId: userId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'AttendanceRepositoryFireStoreDataSourceImpl | updateAttendance | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteAttendance(
      AttendanceDeleteData attendanceDeleteData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      String attendanceId = attendanceDeleteData.attendanceId;

      String shopId = attendanceDeleteData.shopId;

      bool hasDeleted =
          await iAttendanceServiceFireStoreDataSource.deleteAttendance(
        attendanceId: attendanceId,
        shopId: shopId,
        userId: userId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'AttendanceRepositoryFireStoreDataSourceImpl | deleteAttendance | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, AttendanceEntity>> getAttendance(
      AttendanceQuery attendanceQuery) async {
    try {
      final String? attendanceId = attendanceQuery.attendanceId;

      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      final String? shopId = attendanceQuery.shopId;

      if (attendanceId == null || shopId == null || userId == null) {
        return const Left<FireStoreDbFailure, AttendanceEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final AttendanceEntity? attendance =
          await iAttendanceServiceFireStoreDataSource.getAttendance(
        attendanceId: attendanceId,
        shopId: shopId,
        userId: userId,
      );

      if (attendance == null) {
        return const Left<DbFailure, AttendanceEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, AttendanceEntity>(attendance);
    } catch (e) {
      debugPrint(
          'AttendanceRepositoryFireStoreDataSourceImpl | getAttendance | error: $e');
      return const Left<DbFailure, AttendanceEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<AttendanceEntity>>> getAllAttendances(
      AttendanceListQuery attendanceListQuery) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      final String? shopId = attendanceListQuery.shopId;

      if (shopId == null || userId == null) {
        return const Left<FireStoreDbFailure, List<AttendanceEntity>>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }

      final List<AttendanceEntity>? allAttendances =
          await iAttendanceServiceFireStoreDataSource.getAllAttendances(
        shopId: shopId,
        userId: userId,
      );

      if (allAttendances != null) {
        return Right<IFailure, List<AttendanceEntity>>(allAttendances);
      }

      return const Left<DbFailure, List<AttendanceEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'AttendanceRepositoryFireStoreDataSourceImpl | getAllAttendances | error: $e');
      return const Left<DbFailure, List<AttendanceEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
