import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:staff/constants/staff_fire_store_path_const.dart';
import 'i_data_sources/i_staff_service_fire_store_data_source.dart';

import '../../../domain/entities/staff_entity.dart';
import '../../models/staff_model.dart';

class StaffServiceFireStoreDataSourceImpl
    implements IStaffServiceFireStoreDataSource {
  StaffServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveStaff({
    required StaffModel staff,
    required String shopId,
  }) async {
    try {
      final String collectionPath = StaffFireStorePathConst.staffCollection(
        shopId: shopId,
      );

      final String? staffId = await iFireStoreDbCrudService.saveDocument(
        data: staff.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Staff Saved Successfully',
      );
      debugPrint(
          'StaffServiceFireStoreDataSourceImpl | saveStaff | staffId: $staffId');

      if (staffId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: StaffModel(userId: staffId).toJson(),
          collectionPath: collectionPath,
          id: staffId,
        );
        return staffId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'StaffServiceFireStoreDataSourceImpl | saveStaff | Error saving Staff: $e');
      return null;
    }
  }

  @override
  Future<bool> updateStaff({
    required StaffModel staff,
    required String shopId,
  }) async {
    try {
      final String? staffId = staff.userId;

      if (staffId != null) {
        final String collectionPath = StaffFireStorePathConst.staffCollection(
          shopId: shopId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: staff.toJson(),
          collectionPath: collectionPath,
          id: staffId,
          successTxt: 'Staff updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'StaffServiceFireStoreDataSourceImpl | updateStaff | Error updating Staff: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteStaff({
    required String staffId,
    required String shopId,
  }) async {
    try {
      final String collectionPath = StaffFireStorePathConst.staffCollection(
        shopId: shopId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: staffId,
        successTxt: 'Staff deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'StaffServiceFireStoreDataSourceImpl | deleteStaff | Error deleting Staff: $e');
      return false;
    }
  }

  @override
  Future<StaffEntity?> getStaff({
    required String staffId,
    required String shopId,
  }) async {
    try {
      final String collectionPath = StaffFireStorePathConst.staffById(
        staffId: staffId,
        shopId: shopId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: staffId);

      return json != null ? StaffModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('StaffServiceFireStoreDataSourceImpl | getStaff | error: $e');
      return null;
    }
  }

  @override
  Stream<List<StaffEntity>>? getStreamAllStaffs({
    required String shopId,
  }) {
    try {
      final String collectionPath = StaffFireStorePathConst.staffCollection(
        shopId: shopId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => StaffModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'StaffServiceFireStoreDataSourceImpl | getStreamAllStaffs | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'updatedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
