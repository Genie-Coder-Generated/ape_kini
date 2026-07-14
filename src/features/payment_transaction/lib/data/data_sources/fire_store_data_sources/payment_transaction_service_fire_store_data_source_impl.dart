import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:payment_transaction/constants/payment_transaction_fire_store_path_const.dart';
import 'i_data_sources/i_payment_transaction_service_fire_store_data_source.dart';

import '../../../domain/entities/payment_transaction_entity.dart';
import '../../models/payment_transaction_model.dart';

class PaymentTransactionServiceFireStoreDataSourceImpl
    implements IPaymentTransactionServiceFireStoreDataSource {
  PaymentTransactionServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> savePaymentTransaction({
    required PaymentTransactionModel paymentTransaction,
    required String paymentId,
  }) async {
    try {
      final String collectionPath =
          PaymentTransactionFireStorePathConst.paymentTransactionCollection(
        paymentId: paymentId,
      );

      final String? paymentTransactionId =
          await iFireStoreDbCrudService.saveDocument(
        data: paymentTransaction.toJson(),
        collectionPath: collectionPath,
        successTxt: 'PaymentTransaction Saved Successfully',
      );
      debugPrint(
          'PaymentTransactionServiceFireStoreDataSourceImpl | savePaymentTransaction | paymentTransactionId: $paymentTransactionId');

      if (paymentTransactionId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: PaymentTransactionModel(id: paymentTransactionId).toJson(),
          collectionPath: collectionPath,
          id: paymentTransactionId,
        );
        return paymentTransactionId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'PaymentTransactionServiceFireStoreDataSourceImpl | savePaymentTransaction | Error saving PaymentTransaction: $e');
      return null;
    }
  }

  @override
  Future<bool> updatePaymentTransaction({
    required PaymentTransactionModel paymentTransaction,
    required String paymentId,
  }) async {
    try {
      final String? paymentTransactionId = paymentTransaction.id;

      if (paymentTransactionId != null) {
        final String collectionPath =
            PaymentTransactionFireStorePathConst.paymentTransactionCollection(
          paymentId: paymentId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: paymentTransaction.toJson(),
          collectionPath: collectionPath,
          id: paymentTransactionId,
          successTxt: 'PaymentTransaction updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'PaymentTransactionServiceFireStoreDataSourceImpl | updatePaymentTransaction | Error updating PaymentTransaction: $e');
      return false;
    }
  }

  @override
  Future<bool> deletePaymentTransaction({
    required String paymentTransactionId,
    required String paymentId,
  }) async {
    try {
      final String collectionPath =
          PaymentTransactionFireStorePathConst.paymentTransactionCollection(
        paymentId: paymentId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: paymentTransactionId,
        successTxt: 'PaymentTransaction deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'PaymentTransactionServiceFireStoreDataSourceImpl | deletePaymentTransaction | Error deleting PaymentTransaction: $e');
      return false;
    }
  }

  @override
  Future<PaymentTransactionEntity?> getPaymentTransaction({
    required String paymentTransactionId,
    required String paymentId,
  }) async {
    try {
      final String collectionPath =
          PaymentTransactionFireStorePathConst.paymentTransactionById(
        paymentTransactionId: paymentTransactionId,
        paymentId: paymentId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: paymentTransactionId);

      return json != null ? PaymentTransactionModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'PaymentTransactionServiceFireStoreDataSourceImpl | getPaymentTransaction | error: $e');
      return null;
    }
  }

  @override
  Stream<List<PaymentTransactionEntity>>? getStreamAllPaymentTransactions({
    required String paymentId,
  }) {
    try {
      final String collectionPath =
          PaymentTransactionFireStorePathConst.paymentTransactionCollection(
        paymentId: paymentId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => PaymentTransactionModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'PaymentTransactionServiceFireStoreDataSourceImpl | getStreamAllPaymentTransactions | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'verifiedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
