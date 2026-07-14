import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:refund_transaction/constants/refund_transaction_fire_store_path_const.dart';
import 'i_data_sources/i_refund_transaction_service_fire_store_data_source.dart';

import '../../../domain/entities/refund_transaction_entity.dart';
import '../../models/refund_transaction_model.dart';

class RefundTransactionServiceFireStoreDataSourceImpl
    implements IRefundTransactionServiceFireStoreDataSource {
  RefundTransactionServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveRefundTransaction({
    required RefundTransactionModel refundTransaction,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          RefundTransactionFireStorePathConst.refundTransactionCollection(
        shopId: shopId,
        branchId: branchId,
      );

      final String? refundTransactionId =
          await iFireStoreDbCrudService.saveDocument(
        data: refundTransaction.toJson(),
        collectionPath: collectionPath,
        successTxt: 'RefundTransaction Saved Successfully',
      );
      debugPrint(
          'RefundTransactionServiceFireStoreDataSourceImpl | saveRefundTransaction | refundTransactionId: $refundTransactionId');

      if (refundTransactionId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: RefundTransactionModel(refundId: refundTransactionId).toJson(),
          collectionPath: collectionPath,
          id: refundTransactionId,
        );
        return refundTransactionId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'RefundTransactionServiceFireStoreDataSourceImpl | saveRefundTransaction | Error saving RefundTransaction: $e');
      return null;
    }
  }

  @override
  Future<bool> updateRefundTransaction({
    required RefundTransactionModel refundTransaction,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String? refundTransactionId = refundTransaction.refundId;

      if (refundTransactionId != null) {
        final String collectionPath =
            RefundTransactionFireStorePathConst.refundTransactionCollection(
          shopId: shopId,
          branchId: branchId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: refundTransaction.toJson(),
          collectionPath: collectionPath,
          id: refundTransactionId,
          successTxt: 'RefundTransaction updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'RefundTransactionServiceFireStoreDataSourceImpl | updateRefundTransaction | Error updating RefundTransaction: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteRefundTransaction({
    required String refundTransactionId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          RefundTransactionFireStorePathConst.refundTransactionCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: refundTransactionId,
        successTxt: 'RefundTransaction deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'RefundTransactionServiceFireStoreDataSourceImpl | deleteRefundTransaction | Error deleting RefundTransaction: $e');
      return false;
    }
  }

  @override
  Future<RefundTransactionEntity?> getRefundTransaction({
    required String refundTransactionId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          RefundTransactionFireStorePathConst.refundTransactionById(
        refundTransactionId: refundTransactionId,
        shopId: shopId,
        branchId: branchId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: refundTransactionId);

      return json != null ? RefundTransactionModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'RefundTransactionServiceFireStoreDataSourceImpl | getRefundTransaction | error: $e');
      return null;
    }
  }

  @override
  Future<List<RefundTransactionEntity>?> getAllRefundTransactions({
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          RefundTransactionFireStorePathConst.refundTransactionCollection(
        shopId: shopId,
        branchId: branchId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'RefundTransactionServiceFireStoreDataSourceImpl | getAllRefundTransactions | documentList Type: ${documentList.runtimeType} documentList all refundTransactions: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<RefundTransactionEntity> refundTransactions = documentList
            .map((data) =>
                data == null ? null : RefundTransactionEntity.fromJson(data))
            .whereType<RefundTransactionEntity>()
            .toList();

        debugPrint(
            'RefundTransactionServiceFireStoreDataSourceImpl | getAllRefundTransactions | all refundTransactions: $refundTransactions.toList().toString()} ');

        return refundTransactions;
      }

      return [];
    } catch (e) {
      debugPrint(
          'RefundTransactionServiceFireStoreDataSourceImpl | getAllRefundTransactions | Error getting all refundTransactions: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'quantityRefundedInSellingUnit',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
