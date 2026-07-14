import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:attendance/constants/attendance_fire_store_path_const.dart';
import 'i_data_sources/i_attendance_service_fire_store_data_source.dart';

import '../../../domain/entities/attendance_entity.dart';
import '../../models/attendance_model.dart';

class AttendanceServiceFireStoreDataSourceImpl
    implements IAttendanceServiceFireStoreDataSource {
  AttendanceServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveAttendance({
    required AttendanceModel attendance,
    required String shopId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          AttendanceFireStorePathConst.attendanceCollection(
        shopId: shopId,
        userId: userId,
      );

      final String? attendanceId = await iFireStoreDbCrudService.saveDocument(
        data: attendance.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Attendance Saved Successfully',
      );
      debugPrint(
          'AttendanceServiceFireStoreDataSourceImpl | saveAttendance | attendanceId: $attendanceId');

      if (attendanceId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: AttendanceModel(id: attendanceId).toJson(),
          collectionPath: collectionPath,
          id: attendanceId,
        );
        return attendanceId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'AttendanceServiceFireStoreDataSourceImpl | saveAttendance | Error saving Attendance: $e');
      return null;
    }
  }

  @override
  Future<bool> updateAttendance({
    required AttendanceModel attendance,
    required String shopId,
    required String userId,
  }) async {
    try {
      final String? attendanceId = attendance.id;

      if (attendanceId != null) {
        final String collectionPath =
            AttendanceFireStorePathConst.attendanceCollection(
          shopId: shopId,
          userId: userId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: attendance.toJson(),
          collectionPath: collectionPath,
          id: attendanceId,
          successTxt: 'Attendance updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'AttendanceServiceFireStoreDataSourceImpl | updateAttendance | Error updating Attendance: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteAttendance({
    required String attendanceId,
    required String shopId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          AttendanceFireStorePathConst.attendanceCollection(
        shopId: shopId,
        userId: userId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: attendanceId,
        successTxt: 'Attendance deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'AttendanceServiceFireStoreDataSourceImpl | deleteAttendance | Error deleting Attendance: $e');
      return false;
    }
  }

  @override
  Future<AttendanceEntity?> getAttendance({
    required String attendanceId,
    required String shopId,
    required String userId,
  }) async {
    try {
      final String collectionPath = AttendanceFireStorePathConst.attendanceById(
        attendanceId: attendanceId,
        shopId: shopId,
        userId: userId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: attendanceId);

      return json != null ? AttendanceModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'AttendanceServiceFireStoreDataSourceImpl | getAttendance | error: $e');
      return null;
    }
  }

  @override
  Future<List<AttendanceEntity>?> getAllAttendances({
    required String shopId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          AttendanceFireStorePathConst.attendanceCollection(
        shopId: shopId,
        userId: userId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'AttendanceServiceFireStoreDataSourceImpl | getAllAttendances | documentList Type: ${documentList.runtimeType} documentList all attendances: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<AttendanceEntity> attendances = documentList
            .map(
                (data) => data == null ? null : AttendanceEntity.fromJson(data))
            .whereType<AttendanceEntity>()
            .toList();

        debugPrint(
            'AttendanceServiceFireStoreDataSourceImpl | getAllAttendances | all attendances: $attendances.toList().toString()} ');

        return attendances;
      }

      return [];
    } catch (e) {
      debugPrint(
          'AttendanceServiceFireStoreDataSourceImpl | getAllAttendances | Error getting all attendances: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'date',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
