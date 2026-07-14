import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:cash/constants/cash_fire_store_path_const.dart';
import 'i_data_sources/i_cash_service_fire_store_data_source.dart';

import '../../../domain/entities/cash_entity.dart';
import '../../models/cash_model.dart';

class CashServiceFireStoreDataSourceImpl
    implements ICashServiceFireStoreDataSource {
  CashServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveCash({
    required CashModel cash,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = CashFireStorePathConst.cashCollection(
        shopId: shopId,
        branchId: branchId,
      );

      final String? cashId = await iFireStoreDbCrudService.saveDocument(
        data: cash.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Cash Saved Successfully',
      );
      debugPrint(
          'CashServiceFireStoreDataSourceImpl | saveCash | cashId: $cashId');

      if (cashId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: CashModel(id: cashId).toJson(),
          collectionPath: collectionPath,
          id: cashId,
        );
        return cashId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'CashServiceFireStoreDataSourceImpl | saveCash | Error saving Cash: $e');
      return null;
    }
  }

  @override
  Future<bool> updateCash({
    required CashModel cash,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String? cashId = cash.id;

      if (cashId != null) {
        final String collectionPath = CashFireStorePathConst.cashCollection(
          shopId: shopId,
          branchId: branchId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: cash.toJson(),
          collectionPath: collectionPath,
          id: cashId,
          successTxt: 'Cash updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'CashServiceFireStoreDataSourceImpl | updateCash | Error updating Cash: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteCash({
    required String cashId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = CashFireStorePathConst.cashCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: cashId,
        successTxt: 'Cash deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'CashServiceFireStoreDataSourceImpl | deleteCash | Error deleting Cash: $e');
      return false;
    }
  }

  @override
  Future<CashEntity?> getCash({
    required String cashId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = CashFireStorePathConst.cashById(
        cashId: cashId,
        shopId: shopId,
        branchId: branchId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: cashId);

      return json != null ? CashModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('CashServiceFireStoreDataSourceImpl | getCash | error: $e');
      return null;
    }
  }

  @override
  Stream<List<CashEntity>>? getStreamAllCashs({
    required String shopId,
    required String branchId,
  }) {
    try {
      final String collectionPath = CashFireStorePathConst.cashCollection(
        shopId: shopId,
        branchId: branchId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => CashModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'CashServiceFireStoreDataSourceImpl | getStreamAllCashs | error: $e');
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
