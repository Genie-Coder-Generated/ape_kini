import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:sell_transaction/constants/sell_transaction_fire_store_path_const.dart';
import 'i_data_sources/i_sell_transaction_service_fire_store_data_source.dart';

import '../../../domain/entities/sell_transaction_entity.dart';
import '../../models/sell_transaction_model.dart';

class SellTransactionServiceFireStoreDataSourceImpl
    implements ISellTransactionServiceFireStoreDataSource {
  SellTransactionServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveSellTransaction({
    required SellTransactionModel sellTransaction,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          SellTransactionFireStorePathConst.sellTransactionCollection(
        shopId: shopId,
        branchId: branchId,
      );

      final String? sellTransactionId =
          await iFireStoreDbCrudService.saveDocument(
        data: sellTransaction.toJson(),
        collectionPath: collectionPath,
        successTxt: 'SellTransaction Saved Successfully',
      );
      debugPrint(
          'SellTransactionServiceFireStoreDataSourceImpl | saveSellTransaction | sellTransactionId: $sellTransactionId');

      if (sellTransactionId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: SellTransactionModel(transactionId: sellTransactionId).toJson(),
          collectionPath: collectionPath,
          id: sellTransactionId,
        );
        return sellTransactionId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'SellTransactionServiceFireStoreDataSourceImpl | saveSellTransaction | Error saving SellTransaction: $e');
      return null;
    }
  }

  @override
  Future<bool> updateSellTransaction({
    required SellTransactionModel sellTransaction,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String? sellTransactionId = sellTransaction.transactionId;

      if (sellTransactionId != null) {
        final String collectionPath =
            SellTransactionFireStorePathConst.sellTransactionCollection(
          shopId: shopId,
          branchId: branchId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: sellTransaction.toJson(),
          collectionPath: collectionPath,
          id: sellTransactionId,
          successTxt: 'SellTransaction updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'SellTransactionServiceFireStoreDataSourceImpl | updateSellTransaction | Error updating SellTransaction: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteSellTransaction({
    required String sellTransactionId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          SellTransactionFireStorePathConst.sellTransactionCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: sellTransactionId,
        successTxt: 'SellTransaction deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'SellTransactionServiceFireStoreDataSourceImpl | deleteSellTransaction | Error deleting SellTransaction: $e');
      return false;
    }
  }

  @override
  Future<SellTransactionEntity?> getSellTransaction({
    required String sellTransactionId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          SellTransactionFireStorePathConst.sellTransactionById(
        sellTransactionId: sellTransactionId,
        shopId: shopId,
        branchId: branchId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: sellTransactionId);

      return json != null ? SellTransactionModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'SellTransactionServiceFireStoreDataSourceImpl | getSellTransaction | error: $e');
      return null;
    }
  }

  @override
  Future<List<SellTransactionEntity>?> getAllSellTransactions({
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          SellTransactionFireStorePathConst.sellTransactionCollection(
        shopId: shopId,
        branchId: branchId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'SellTransactionServiceFireStoreDataSourceImpl | getAllSellTransactions | documentList Type: ${documentList.runtimeType} documentList all sellTransactions: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<SellTransactionEntity> sellTransactions = documentList
            .map((data) =>
                data == null ? null : SellTransactionEntity.fromJson(data))
            .whereType<SellTransactionEntity>()
            .toList();

        debugPrint(
            'SellTransactionServiceFireStoreDataSourceImpl | getAllSellTransactions | all sellTransactions: $sellTransactions.toList().toString()} ');

        return sellTransactions;
      }

      return [];
    } catch (e) {
      debugPrint(
          'SellTransactionServiceFireStoreDataSourceImpl | getAllSellTransactions | Error getting all sellTransactions: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'quantityInSellingUnit',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
