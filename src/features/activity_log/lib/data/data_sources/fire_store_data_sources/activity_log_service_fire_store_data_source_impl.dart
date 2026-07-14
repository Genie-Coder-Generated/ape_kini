import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:activity_log/constants/activity_log_fire_store_path_const.dart';
import 'i_data_sources/i_activity_log_service_fire_store_data_source.dart';

import '../../../domain/entities/activity_log_entity.dart';
import '../../models/activity_log_model.dart';

class ActivityLogServiceFireStoreDataSourceImpl
    implements IActivityLogServiceFireStoreDataSource {
  ActivityLogServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveActivityLog({
    required ActivityLogModel activityLog,
  }) async {
    try {
      final String collectionPath =
          ActivityLogFireStorePathConst.activityLogCollection;

      final String? activityLogId = await iFireStoreDbCrudService.saveDocument(
        data: activityLog.toJson(),
        collectionPath: collectionPath,
        successTxt: 'ActivityLog Saved Successfully',
      );
      debugPrint(
          'ActivityLogServiceFireStoreDataSourceImpl | saveActivityLog | activityLogId: $activityLogId');

      if (activityLogId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ActivityLogModel(id: activityLogId).toJson(),
          collectionPath: collectionPath,
          id: activityLogId,
        );
        return activityLogId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ActivityLogServiceFireStoreDataSourceImpl | saveActivityLog | Error saving ActivityLog: $e');
      return null;
    }
  }

  @override
  Future<bool> updateActivityLog({
    required ActivityLogModel activityLog,
  }) async {
    try {
      final String? activityLogId = activityLog.id;

      if (activityLogId != null) {
        final String collectionPath =
            ActivityLogFireStorePathConst.activityLogCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: activityLog.toJson(),
          collectionPath: collectionPath,
          id: activityLogId,
          successTxt: 'ActivityLog updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ActivityLogServiceFireStoreDataSourceImpl | updateActivityLog | Error updating ActivityLog: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteActivityLog({
    required String activityLogId,
  }) async {
    try {
      final String collectionPath =
          ActivityLogFireStorePathConst.activityLogCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: activityLogId,
        successTxt: 'ActivityLog deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ActivityLogServiceFireStoreDataSourceImpl | deleteActivityLog | Error deleting ActivityLog: $e');
      return false;
    }
  }

  @override
  Future<ActivityLogEntity?> getActivityLog({
    required String activityLogId,
  }) async {
    try {
      final String collectionPath =
          ActivityLogFireStorePathConst.activityLogById(
        activityLogId: activityLogId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: activityLogId);

      return json != null ? ActivityLogModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'ActivityLogServiceFireStoreDataSourceImpl | getActivityLog | error: $e');
      return null;
    }
  }

  @override
  Stream<List<ActivityLogEntity>>? getStreamAllActivityLogs() {
    try {
      final String collectionPath =
          ActivityLogFireStorePathConst.activityLogCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => ActivityLogModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'ActivityLogServiceFireStoreDataSourceImpl | getStreamAllActivityLogs | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
