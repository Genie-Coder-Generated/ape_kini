import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:subscription_plan/constants/subscription_plan_fire_store_path_const.dart';
import 'i_data_sources/i_subscription_plan_service_fire_store_data_source.dart';

import '../../../domain/entities/subscription_plan_entity.dart';
import '../../models/subscription_plan_model.dart';

class SubscriptionPlanServiceFireStoreDataSourceImpl
    implements ISubscriptionPlanServiceFireStoreDataSource {
  SubscriptionPlanServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveSubscriptionPlan({
    required SubscriptionPlanModel subscriptionPlan,
  }) async {
    try {
      final String collectionPath =
          SubscriptionPlanFireStorePathConst.subscriptionPlanCollection;

      final String? subscriptionPlanId =
          await iFireStoreDbCrudService.saveDocument(
        data: subscriptionPlan.toJson(),
        collectionPath: collectionPath,
        successTxt: 'SubscriptionPlan Saved Successfully',
      );
      debugPrint(
          'SubscriptionPlanServiceFireStoreDataSourceImpl | saveSubscriptionPlan | subscriptionPlanId: $subscriptionPlanId');

      if (subscriptionPlanId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: SubscriptionPlanModel(id: subscriptionPlanId).toJson(),
          collectionPath: collectionPath,
          id: subscriptionPlanId,
        );
        return subscriptionPlanId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'SubscriptionPlanServiceFireStoreDataSourceImpl | saveSubscriptionPlan | Error saving SubscriptionPlan: $e');
      return null;
    }
  }

  @override
  Future<bool> updateSubscriptionPlan({
    required SubscriptionPlanModel subscriptionPlan,
  }) async {
    try {
      final String? subscriptionPlanId = subscriptionPlan.id;

      if (subscriptionPlanId != null) {
        final String collectionPath =
            SubscriptionPlanFireStorePathConst.subscriptionPlanCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: subscriptionPlan.toJson(),
          collectionPath: collectionPath,
          id: subscriptionPlanId,
          successTxt: 'SubscriptionPlan updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'SubscriptionPlanServiceFireStoreDataSourceImpl | updateSubscriptionPlan | Error updating SubscriptionPlan: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteSubscriptionPlan({
    required String subscriptionPlanId,
  }) async {
    try {
      final String collectionPath =
          SubscriptionPlanFireStorePathConst.subscriptionPlanCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: subscriptionPlanId,
        successTxt: 'SubscriptionPlan deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'SubscriptionPlanServiceFireStoreDataSourceImpl | deleteSubscriptionPlan | Error deleting SubscriptionPlan: $e');
      return false;
    }
  }

  @override
  Future<SubscriptionPlanEntity?> getSubscriptionPlan({
    required String subscriptionPlanId,
  }) async {
    try {
      final String collectionPath =
          SubscriptionPlanFireStorePathConst.subscriptionPlanById(
        subscriptionPlanId: subscriptionPlanId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: subscriptionPlanId);

      return json != null ? SubscriptionPlanModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'SubscriptionPlanServiceFireStoreDataSourceImpl | getSubscriptionPlan | error: $e');
      return null;
    }
  }

  @override
  Future<List<SubscriptionPlanEntity>?> getAllSubscriptionPlans() async {
    try {
      final String collectionPath =
          SubscriptionPlanFireStorePathConst.subscriptionPlanCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'SubscriptionPlanServiceFireStoreDataSourceImpl | getAllSubscriptionPlans | documentList Type: ${documentList.runtimeType} documentList all subscriptionPlans: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<SubscriptionPlanEntity> subscriptionPlans = documentList
            .map((data) =>
                data == null ? null : SubscriptionPlanEntity.fromJson(data))
            .whereType<SubscriptionPlanEntity>()
            .toList();

        debugPrint(
            'SubscriptionPlanServiceFireStoreDataSourceImpl | getAllSubscriptionPlans | all subscriptionPlans: $subscriptionPlans.toList().toString()} ');

        return subscriptionPlans;
      }

      return [];
    } catch (e) {
      debugPrint(
          'SubscriptionPlanServiceFireStoreDataSourceImpl | getAllSubscriptionPlans | Error getting all subscriptionPlans: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'price',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
