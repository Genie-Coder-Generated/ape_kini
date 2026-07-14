import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:re_payment/constants/re_payment_fire_store_path_const.dart';
import 'i_data_sources/i_re_payment_service_fire_store_data_source.dart';

import '../../../domain/entities/re_payment_entity.dart';
import '../../models/re_payment_model.dart';

class RePaymentServiceFireStoreDataSourceImpl
    implements IRePaymentServiceFireStoreDataSource {
  RePaymentServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveRePayment({
    required RePaymentModel rePayment,
    required String shopId,
    required String customerId,
  }) async {
    try {
      final String collectionPath =
          RePaymentFireStorePathConst.rePaymentCollection(
        shopId: shopId,
        customerId: customerId,
      );

      final String? rePaymentId = await iFireStoreDbCrudService.saveDocument(
        data: rePayment.toJson(),
        collectionPath: collectionPath,
        successTxt: 'RePayment Saved Successfully',
      );
      debugPrint(
          'RePaymentServiceFireStoreDataSourceImpl | saveRePayment | rePaymentId: $rePaymentId');

      if (rePaymentId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: RePaymentModel(id: rePaymentId).toJson(),
          collectionPath: collectionPath,
          id: rePaymentId,
        );
        return rePaymentId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'RePaymentServiceFireStoreDataSourceImpl | saveRePayment | Error saving RePayment: $e');
      return null;
    }
  }

  @override
  Future<bool> updateRePayment({
    required RePaymentModel rePayment,
    required String shopId,
    required String customerId,
  }) async {
    try {
      final String? rePaymentId = rePayment.id;

      if (rePaymentId != null) {
        final String collectionPath =
            RePaymentFireStorePathConst.rePaymentCollection(
          shopId: shopId,
          customerId: customerId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: rePayment.toJson(),
          collectionPath: collectionPath,
          id: rePaymentId,
          successTxt: 'RePayment updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'RePaymentServiceFireStoreDataSourceImpl | updateRePayment | Error updating RePayment: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteRePayment({
    required String rePaymentId,
    required String shopId,
    required String customerId,
  }) async {
    try {
      final String collectionPath =
          RePaymentFireStorePathConst.rePaymentCollection(
        shopId: shopId,
        customerId: customerId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: rePaymentId,
        successTxt: 'RePayment deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'RePaymentServiceFireStoreDataSourceImpl | deleteRePayment | Error deleting RePayment: $e');
      return false;
    }
  }

  @override
  Future<RePaymentEntity?> getRePayment({
    required String rePaymentId,
    required String shopId,
    required String customerId,
  }) async {
    try {
      final String collectionPath = RePaymentFireStorePathConst.rePaymentById(
        rePaymentId: rePaymentId,
        shopId: shopId,
        customerId: customerId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: rePaymentId);

      return json != null ? RePaymentModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'RePaymentServiceFireStoreDataSourceImpl | getRePayment | error: $e');
      return null;
    }
  }

  @override
  Stream<List<RePaymentEntity>>? getStreamAllRePayments({
    required String shopId,
    required String customerId,
  }) {
    try {
      final String collectionPath =
          RePaymentFireStorePathConst.rePaymentCollection(
        shopId: shopId,
        customerId: customerId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => RePaymentModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'RePaymentServiceFireStoreDataSourceImpl | getStreamAllRePayments | error: $e');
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
