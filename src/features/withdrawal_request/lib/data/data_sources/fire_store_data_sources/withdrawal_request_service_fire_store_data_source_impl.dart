import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:withdrawal_request/constants/withdrawal_request_fire_store_path_const.dart';
import 'i_data_sources/i_withdrawal_request_service_fire_store_data_source.dart';

import '../../../domain/entities/withdrawal_request_entity.dart';
import '../../models/withdrawal_request_model.dart';

class WithdrawalRequestServiceFireStoreDataSourceImpl
    implements IWithdrawalRequestServiceFireStoreDataSource {
  WithdrawalRequestServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveWithdrawalRequest({
    required WithdrawalRequestModel withdrawalRequest,
  }) async {
    try {
      final String collectionPath =
          WithdrawalRequestFireStorePathConst.withdrawalRequestCollection;

      final String? withdrawalRequestId =
          await iFireStoreDbCrudService.saveDocument(
        data: withdrawalRequest.toJson(),
        collectionPath: collectionPath,
        successTxt: 'WithdrawalRequest Saved Successfully',
      );
      debugPrint(
          'WithdrawalRequestServiceFireStoreDataSourceImpl | saveWithdrawalRequest | withdrawalRequestId: $withdrawalRequestId');

      if (withdrawalRequestId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: WithdrawalRequestModel(id: withdrawalRequestId).toJson(),
          collectionPath: collectionPath,
          id: withdrawalRequestId,
        );
        return withdrawalRequestId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'WithdrawalRequestServiceFireStoreDataSourceImpl | saveWithdrawalRequest | Error saving WithdrawalRequest: $e');
      return null;
    }
  }

  @override
  Future<bool> updateWithdrawalRequest({
    required WithdrawalRequestModel withdrawalRequest,
  }) async {
    try {
      final String? withdrawalRequestId = withdrawalRequest.id;

      if (withdrawalRequestId != null) {
        final String collectionPath =
            WithdrawalRequestFireStorePathConst.withdrawalRequestCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: withdrawalRequest.toJson(),
          collectionPath: collectionPath,
          id: withdrawalRequestId,
          successTxt: 'WithdrawalRequest updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'WithdrawalRequestServiceFireStoreDataSourceImpl | updateWithdrawalRequest | Error updating WithdrawalRequest: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteWithdrawalRequest({
    required String withdrawalRequestId,
  }) async {
    try {
      final String collectionPath =
          WithdrawalRequestFireStorePathConst.withdrawalRequestCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: withdrawalRequestId,
        successTxt: 'WithdrawalRequest deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'WithdrawalRequestServiceFireStoreDataSourceImpl | deleteWithdrawalRequest | Error deleting WithdrawalRequest: $e');
      return false;
    }
  }

  @override
  Future<WithdrawalRequestEntity?> getWithdrawalRequest({
    required String withdrawalRequestId,
  }) async {
    try {
      final String collectionPath =
          WithdrawalRequestFireStorePathConst.withdrawalRequestById(
        withdrawalRequestId: withdrawalRequestId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: withdrawalRequestId);

      return json != null ? WithdrawalRequestModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'WithdrawalRequestServiceFireStoreDataSourceImpl | getWithdrawalRequest | error: $e');
      return null;
    }
  }

  @override
  Stream<List<WithdrawalRequestEntity>>? getStreamAllWithdrawalRequests() {
    try {
      final String collectionPath =
          WithdrawalRequestFireStorePathConst.withdrawalRequestCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => WithdrawalRequestModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'WithdrawalRequestServiceFireStoreDataSourceImpl | getStreamAllWithdrawalRequests | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'processedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
