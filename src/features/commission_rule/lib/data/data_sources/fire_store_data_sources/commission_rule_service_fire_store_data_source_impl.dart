import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:commission_rule/constants/commission_rule_fire_store_path_const.dart';
import 'i_data_sources/i_commission_rule_service_fire_store_data_source.dart';

import '../../../domain/entities/commission_rule_entity.dart';
import '../../models/commission_rule_model.dart';

class CommissionRuleServiceFireStoreDataSourceImpl
    implements ICommissionRuleServiceFireStoreDataSource {
  CommissionRuleServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveCommissionRule({
    required CommissionRuleModel commissionRule,
  }) async {
    try {
      final String collectionPath =
          CommissionRuleFireStorePathConst.commissionRuleCollection;

      final String? commissionRuleId =
          await iFireStoreDbCrudService.saveDocument(
        data: commissionRule.toJson(),
        collectionPath: collectionPath,
        successTxt: 'CommissionRule Saved Successfully',
      );
      debugPrint(
          'CommissionRuleServiceFireStoreDataSourceImpl | saveCommissionRule | commissionRuleId: $commissionRuleId');

      if (commissionRuleId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: CommissionRuleModel(id: commissionRuleId).toJson(),
          collectionPath: collectionPath,
          id: commissionRuleId,
        );
        return commissionRuleId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'CommissionRuleServiceFireStoreDataSourceImpl | saveCommissionRule | Error saving CommissionRule: $e');
      return null;
    }
  }

  @override
  Future<bool> updateCommissionRule({
    required CommissionRuleModel commissionRule,
  }) async {
    try {
      final String? commissionRuleId = commissionRule.id;

      if (commissionRuleId != null) {
        final String collectionPath =
            CommissionRuleFireStorePathConst.commissionRuleCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: commissionRule.toJson(),
          collectionPath: collectionPath,
          id: commissionRuleId,
          successTxt: 'CommissionRule updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'CommissionRuleServiceFireStoreDataSourceImpl | updateCommissionRule | Error updating CommissionRule: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteCommissionRule({
    required String commissionRuleId,
  }) async {
    try {
      final String collectionPath =
          CommissionRuleFireStorePathConst.commissionRuleCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: commissionRuleId,
        successTxt: 'CommissionRule deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'CommissionRuleServiceFireStoreDataSourceImpl | deleteCommissionRule | Error deleting CommissionRule: $e');
      return false;
    }
  }

  @override
  Future<CommissionRuleEntity?> getCommissionRule({
    required String commissionRuleId,
  }) async {
    try {
      final String collectionPath =
          CommissionRuleFireStorePathConst.commissionRuleById(
        commissionRuleId: commissionRuleId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: commissionRuleId);

      return json != null ? CommissionRuleModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'CommissionRuleServiceFireStoreDataSourceImpl | getCommissionRule | error: $e');
      return null;
    }
  }

  @override
  Stream<List<CommissionRuleEntity>>? getStreamAllCommissionRules() {
    try {
      final String collectionPath =
          CommissionRuleFireStorePathConst.commissionRuleCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => CommissionRuleModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'CommissionRuleServiceFireStoreDataSourceImpl | getStreamAllCommissionRules | error: $e');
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
