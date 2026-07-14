import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:activity_log/applications/data/models/activity_log_form_data.dart';
import 'package:activity_log/applications/data/models/activity_log_delete_data.dart';
import 'package:activity_log/applications/data/models/activity_log_list_query.dart';
import 'package:activity_log/applications/data/models/activity_log_query.dart';
import 'package:activity_log/data/data_sources/fire_store_data_sources/i_data_sources/i_activity_log_service_fire_store_data_source.dart';

import '../../data/models/activity_log_model.dart';
import '../entities/activity_log_entity.dart';
import 'i_repositories/i_activity_log_repository.dart';

class ActivityLogRepositoryFireStoreDataSourceImpl
    implements IActivityLogRepository {
  ActivityLogRepositoryFireStoreDataSourceImpl(
      {required this.iActivityLogServiceFireStoreDataSource});

  final IActivityLogServiceFireStoreDataSource
      iActivityLogServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveActivityLog(
      ActivityLogFormData activityLogFormData) async {
    try {
      ActivityLogEntity activityLogEntity =
          activityLogFormData.activityLogEntity;
      final ActivityLogModel activityLogModel =
          ActivityLogModel.fromJson(activityLogEntity.toJson());

      final String? activityLogId =
          await iActivityLogServiceFireStoreDataSource.saveActivityLog(
        activityLog: activityLogModel,
      );

      if (activityLogId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(activityLogId);
    } catch (e) {
      debugPrint(
          'ActivityLogRepositoryFireStoreDataSourceImpl | saveActivityLog | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateActivityLog(
      ActivityLogFormData activityLogFormData) async {
    try {
      ActivityLogEntity activityLogEntity =
          activityLogFormData.activityLogEntity;
      final ActivityLogModel activityLogModel =
          ActivityLogModel.fromJson(activityLogEntity.toJson());

      bool isUpdated =
          await iActivityLogServiceFireStoreDataSource.updateActivityLog(
        activityLog: activityLogModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ActivityLogRepositoryFireStoreDataSourceImpl | updateActivityLog | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteActivityLog(
      ActivityLogDeleteData activityLogDeleteData) async {
    try {
      String activityLogId = activityLogDeleteData.activityLogId;

      bool hasDeleted =
          await iActivityLogServiceFireStoreDataSource.deleteActivityLog(
        activityLogId: activityLogId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ActivityLogRepositoryFireStoreDataSourceImpl | deleteActivityLog | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ActivityLogEntity>> getActivityLog(
      ActivityLogQuery activityLogQuery) async {
    try {
      final String? activityLogId = activityLogQuery.activityLogId;

      if (activityLogId == null) {
        return const Left<FireStoreDbFailure, ActivityLogEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ActivityLogEntity? activityLog =
          await iActivityLogServiceFireStoreDataSource.getActivityLog(
        activityLogId: activityLogId,
      );

      if (activityLog == null) {
        return const Left<DbFailure, ActivityLogEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ActivityLogEntity>(activityLog);
    } catch (e) {
      debugPrint(
          'ActivityLogRepositoryFireStoreDataSourceImpl | getActivityLog | error: $e');
      return const Left<DbFailure, ActivityLogEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<ActivityLogEntity>>> getStreamAllActivityLogs(
      ActivityLogListQuery activityLogListQuery) {
    try {
      return optionOf<Stream<List<ActivityLogEntity>>>(
          iActivityLogServiceFireStoreDataSource.getStreamAllActivityLogs());
    } catch (e) {
      debugPrint(
          'ActivityLogRepositoryFireStoreDataSourceImpl | getStreamAllActivityLogs | error: $e');
      return none();
    }
  }
}
