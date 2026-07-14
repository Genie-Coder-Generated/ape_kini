import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:payment_ref/constants/payment_ref_fire_store_path_const.dart';
import 'i_data_sources/i_payment_ref_service_fire_store_data_source.dart';

import '../../../domain/entities/payment_ref_entity.dart';
import '../../models/payment_ref_model.dart';

class PaymentRefServiceFireStoreDataSourceImpl
    implements IPaymentRefServiceFireStoreDataSource {
  PaymentRefServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> savePaymentRef({
    required PaymentRefModel paymentRef,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          PaymentRefFireStorePathConst.paymentRefCollection(
        shopId: shopId,
      );

      final String? paymentRefId = await iFireStoreDbCrudService.saveDocument(
        data: paymentRef.toJson(),
        collectionPath: collectionPath,
        successTxt: 'PaymentRef Saved Successfully',
      );
      debugPrint(
          'PaymentRefServiceFireStoreDataSourceImpl | savePaymentRef | paymentRefId: $paymentRefId');

      if (paymentRefId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: PaymentRefModel(id: paymentRefId).toJson(),
          collectionPath: collectionPath,
          id: paymentRefId,
        );
        return paymentRefId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'PaymentRefServiceFireStoreDataSourceImpl | savePaymentRef | Error saving PaymentRef: $e');
      return null;
    }
  }

  @override
  Future<bool> updatePaymentRef({
    required PaymentRefModel paymentRef,
    required String shopId,
  }) async {
    try {
      final String? paymentRefId = paymentRef.id;

      if (paymentRefId != null) {
        final String collectionPath =
            PaymentRefFireStorePathConst.paymentRefCollection(
          shopId: shopId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: paymentRef.toJson(),
          collectionPath: collectionPath,
          id: paymentRefId,
          successTxt: 'PaymentRef updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'PaymentRefServiceFireStoreDataSourceImpl | updatePaymentRef | Error updating PaymentRef: $e');
      return false;
    }
  }

  @override
  Future<bool> deletePaymentRef({
    required String paymentRefId,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          PaymentRefFireStorePathConst.paymentRefCollection(
        shopId: shopId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: paymentRefId,
        successTxt: 'PaymentRef deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'PaymentRefServiceFireStoreDataSourceImpl | deletePaymentRef | Error deleting PaymentRef: $e');
      return false;
    }
  }

  @override
  Future<PaymentRefEntity?> getPaymentRef({
    required String paymentRefId,
    required String shopId,
  }) async {
    try {
      final String collectionPath = PaymentRefFireStorePathConst.paymentRefById(
        paymentRefId: paymentRefId,
        shopId: shopId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: paymentRefId);

      return json != null ? PaymentRefModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'PaymentRefServiceFireStoreDataSourceImpl | getPaymentRef | error: $e');
      return null;
    }
  }

  @override
  Stream<List<PaymentRefEntity>>? getStreamAllPaymentRefs({
    required String shopId,
  }) {
    try {
      final String collectionPath =
          PaymentRefFireStorePathConst.paymentRefCollection(
        shopId: shopId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => PaymentRefModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'PaymentRefServiceFireStoreDataSourceImpl | getStreamAllPaymentRefs | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'amount',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
