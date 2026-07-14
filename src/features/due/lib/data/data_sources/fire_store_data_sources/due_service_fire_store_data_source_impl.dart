import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:due/constants/due_fire_store_path_const.dart';
import 'i_data_sources/i_due_service_fire_store_data_source.dart';

import '../../../domain/entities/due_entity.dart';
import '../../models/due_model.dart';

class DueServiceFireStoreDataSourceImpl
    implements IDueServiceFireStoreDataSource {
  DueServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveDue({
    required DueModel due,
    required String shopId,
    required String customerId,
  }) async {
    try {
      final String collectionPath = DueFireStorePathConst.dueCollection(
        shopId: shopId,
        customerId: customerId,
      );

      final String? dueId = await iFireStoreDbCrudService.saveDocument(
        data: due.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Due Saved Successfully',
      );
      debugPrint('DueServiceFireStoreDataSourceImpl | saveDue | dueId: $dueId');

      if (dueId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: DueModel(id: dueId).toJson(),
          collectionPath: collectionPath,
          id: dueId,
        );
        return dueId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'DueServiceFireStoreDataSourceImpl | saveDue | Error saving Due: $e');
      return null;
    }
  }

  @override
  Future<bool> updateDue({
    required DueModel due,
    required String shopId,
    required String customerId,
  }) async {
    try {
      final String? dueId = due.id;

      if (dueId != null) {
        final String collectionPath = DueFireStorePathConst.dueCollection(
          shopId: shopId,
          customerId: customerId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: due.toJson(),
          collectionPath: collectionPath,
          id: dueId,
          successTxt: 'Due updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'DueServiceFireStoreDataSourceImpl | updateDue | Error updating Due: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteDue({
    required String dueId,
    required String shopId,
    required String customerId,
  }) async {
    try {
      final String collectionPath = DueFireStorePathConst.dueCollection(
        shopId: shopId,
        customerId: customerId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: dueId,
        successTxt: 'Due deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'DueServiceFireStoreDataSourceImpl | deleteDue | Error deleting Due: $e');
      return false;
    }
  }

  @override
  Future<DueEntity?> getDue({
    required String dueId,
    required String shopId,
    required String customerId,
  }) async {
    try {
      final String collectionPath = DueFireStorePathConst.dueById(
        dueId: dueId,
        shopId: shopId,
        customerId: customerId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: dueId);

      return json != null ? DueModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('DueServiceFireStoreDataSourceImpl | getDue | error: $e');
      return null;
    }
  }

  @override
  Stream<List<DueEntity>>? getStreamAllDues({
    required String shopId,
    required String customerId,
  }) {
    try {
      final String collectionPath = DueFireStorePathConst.dueCollection(
        shopId: shopId,
        customerId: customerId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => DueModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'DueServiceFireStoreDataSourceImpl | getStreamAllDues | error: $e');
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
