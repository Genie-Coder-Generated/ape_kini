import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:admin/constants/admin_fire_store_path_const.dart';
import 'i_data_sources/i_admin_service_fire_store_data_source.dart';

import '../../../domain/entities/admin_entity.dart';
import '../../models/admin_model.dart';

class AdminServiceFireStoreDataSourceImpl
    implements IAdminServiceFireStoreDataSource {
  AdminServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveAdmin({
    required AdminModel admin,
  }) async {
    try {
      final String collectionPath = AdminFireStorePathConst.adminCollection;

      final String? adminId = await iFireStoreDbCrudService.saveDocument(
        data: admin.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Admin Saved Successfully',
      );
      debugPrint(
          'AdminServiceFireStoreDataSourceImpl | saveAdmin | adminId: $adminId');

      if (adminId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: AdminModel(id: adminId).toJson(),
          collectionPath: collectionPath,
          id: adminId,
        );
        return adminId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'AdminServiceFireStoreDataSourceImpl | saveAdmin | Error saving Admin: $e');
      return null;
    }
  }

  @override
  Future<bool> updateAdmin({
    required AdminModel admin,
  }) async {
    try {
      final String? adminId = admin.id;

      if (adminId != null) {
        final String collectionPath = AdminFireStorePathConst.adminCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: admin.toJson(),
          collectionPath: collectionPath,
          id: adminId,
          successTxt: 'Admin updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'AdminServiceFireStoreDataSourceImpl | updateAdmin | Error updating Admin: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteAdmin({
    required String adminId,
  }) async {
    try {
      final String collectionPath = AdminFireStorePathConst.adminCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: adminId,
        successTxt: 'Admin deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'AdminServiceFireStoreDataSourceImpl | deleteAdmin | Error deleting Admin: $e');
      return false;
    }
  }

  @override
  Future<AdminEntity?> getAdmin({
    required String adminId,
  }) async {
    try {
      final String collectionPath = AdminFireStorePathConst.adminById(
        adminId: adminId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: adminId);

      return json != null ? AdminModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('AdminServiceFireStoreDataSourceImpl | getAdmin | error: $e');
      return null;
    }
  }

  @override
  Stream<List<AdminEntity>>? getStreamAllAdmins() {
    try {
      final String collectionPath = AdminFireStorePathConst.adminCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => AdminModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'AdminServiceFireStoreDataSourceImpl | getStreamAllAdmins | error: $e');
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
