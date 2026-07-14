import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:payment/constants/payment_fire_store_path_const.dart';
import 'i_data_sources/i_payment_service_fire_store_data_source.dart';

import '../../../domain/entities/payment_entity.dart';
import '../../models/payment_model.dart';

class PaymentServiceFireStoreDataSourceImpl
    implements IPaymentServiceFireStoreDataSource {
  PaymentServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> savePayment({
    required PaymentModel payment,
  }) async {
    try {
      final String collectionPath = PaymentFireStorePathConst.paymentCollection;

      final String? paymentId = await iFireStoreDbCrudService.saveDocument(
        data: payment.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Payment Saved Successfully',
      );
      debugPrint(
          'PaymentServiceFireStoreDataSourceImpl | savePayment | paymentId: $paymentId');

      if (paymentId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: PaymentModel(id: paymentId).toJson(),
          collectionPath: collectionPath,
          id: paymentId,
        );
        return paymentId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'PaymentServiceFireStoreDataSourceImpl | savePayment | Error saving Payment: $e');
      return null;
    }
  }

  @override
  Future<bool> updatePayment({
    required PaymentModel payment,
  }) async {
    try {
      final String? paymentId = payment.id;

      if (paymentId != null) {
        final String collectionPath =
            PaymentFireStorePathConst.paymentCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: payment.toJson(),
          collectionPath: collectionPath,
          id: paymentId,
          successTxt: 'Payment updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'PaymentServiceFireStoreDataSourceImpl | updatePayment | Error updating Payment: $e');
      return false;
    }
  }

  @override
  Future<bool> deletePayment({
    required String paymentId,
  }) async {
    try {
      final String collectionPath = PaymentFireStorePathConst.paymentCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: paymentId,
        successTxt: 'Payment deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'PaymentServiceFireStoreDataSourceImpl | deletePayment | Error deleting Payment: $e');
      return false;
    }
  }

  @override
  Future<PaymentEntity?> getPayment({
    required String paymentId,
  }) async {
    try {
      final String collectionPath = PaymentFireStorePathConst.paymentById(
        paymentId: paymentId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: paymentId);

      return json != null ? PaymentModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'PaymentServiceFireStoreDataSourceImpl | getPayment | error: $e');
      return null;
    }
  }

  @override
  Stream<List<PaymentEntity>>? getStreamAllPayments() {
    try {
      final String collectionPath = PaymentFireStorePathConst.paymentCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => PaymentModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'PaymentServiceFireStoreDataSourceImpl | getStreamAllPayments | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'paidAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
