import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:subscription/constants/subscription_fire_store_path_const.dart';
import 'i_data_sources/i_subscription_service_fire_store_data_source.dart';

import '../../../domain/entities/subscription_entity.dart';
import '../../models/subscription_model.dart';

class SubscriptionServiceFireStoreDataSourceImpl
    implements ISubscriptionServiceFireStoreDataSource {
  SubscriptionServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveSubscription({
    required SubscriptionModel subscription,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          SubscriptionFireStorePathConst.subscriptionCollection(
        shopId: shopId,
      );

      final String? subscriptionId = await iFireStoreDbCrudService.saveDocument(
        data: subscription.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Subscription Saved Successfully',
      );
      debugPrint(
          'SubscriptionServiceFireStoreDataSourceImpl | saveSubscription | subscriptionId: $subscriptionId');

      if (subscriptionId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: SubscriptionModel(id: subscriptionId).toJson(),
          collectionPath: collectionPath,
          id: subscriptionId,
        );
        return subscriptionId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'SubscriptionServiceFireStoreDataSourceImpl | saveSubscription | Error saving Subscription: $e');
      return null;
    }
  }

  @override
  Future<bool> updateSubscription({
    required SubscriptionModel subscription,
    required String shopId,
  }) async {
    try {
      final String? subscriptionId = subscription.id;

      if (subscriptionId != null) {
        final String collectionPath =
            SubscriptionFireStorePathConst.subscriptionCollection(
          shopId: shopId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: subscription.toJson(),
          collectionPath: collectionPath,
          id: subscriptionId,
          successTxt: 'Subscription updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'SubscriptionServiceFireStoreDataSourceImpl | updateSubscription | Error updating Subscription: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteSubscription({
    required String subscriptionId,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          SubscriptionFireStorePathConst.subscriptionCollection(
        shopId: shopId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: subscriptionId,
        successTxt: 'Subscription deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'SubscriptionServiceFireStoreDataSourceImpl | deleteSubscription | Error deleting Subscription: $e');
      return false;
    }
  }

  @override
  Future<SubscriptionEntity?> getSubscription({
    required String subscriptionId,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          SubscriptionFireStorePathConst.subscriptionById(
        subscriptionId: subscriptionId,
        shopId: shopId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: subscriptionId);

      return json != null ? SubscriptionModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'SubscriptionServiceFireStoreDataSourceImpl | getSubscription | error: $e');
      return null;
    }
  }

  @override
  Future<List<SubscriptionEntity>?> getAllSubscriptions({
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          SubscriptionFireStorePathConst.subscriptionCollection(
        shopId: shopId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'SubscriptionServiceFireStoreDataSourceImpl | getAllSubscriptions | documentList Type: ${documentList.runtimeType} documentList all subscriptions: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<SubscriptionEntity> subscriptions = documentList
            .map((data) =>
                data == null ? null : SubscriptionEntity.fromJson(data))
            .whereType<SubscriptionEntity>()
            .toList();

        debugPrint(
            'SubscriptionServiceFireStoreDataSourceImpl | getAllSubscriptions | all subscriptions: $subscriptions.toList().toString()} ');

        return subscriptions;
      }

      return [];
    } catch (e) {
      debugPrint(
          'SubscriptionServiceFireStoreDataSourceImpl | getAllSubscriptions | Error getting all subscriptions: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'startAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
