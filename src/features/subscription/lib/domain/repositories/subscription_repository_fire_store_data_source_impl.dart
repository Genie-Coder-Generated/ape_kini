import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:subscription/applications/data/models/subscription_form_data.dart';
import 'package:subscription/applications/data/models/subscription_delete_data.dart';
import 'package:subscription/applications/data/models/subscription_list_query.dart';
import 'package:subscription/applications/data/models/subscription_query.dart';
import 'package:subscription/data/data_sources/fire_store_data_sources/i_data_sources/i_subscription_service_fire_store_data_source.dart';

import '../../data/models/subscription_model.dart';
import '../entities/subscription_entity.dart';
import 'i_repositories/i_subscription_repository.dart';

class SubscriptionRepositoryFireStoreDataSourceImpl
    implements ISubscriptionRepository {
  SubscriptionRepositoryFireStoreDataSourceImpl(
      {required this.iSubscriptionServiceFireStoreDataSource});

  final ISubscriptionServiceFireStoreDataSource
      iSubscriptionServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveSubscription(
      SubscriptionFormData subscriptionFormData) async {
    try {
      SubscriptionEntity subscriptionEntity =
          subscriptionFormData.subscriptionEntity;
      final SubscriptionModel subscriptionModel =
          SubscriptionModel.fromJson(subscriptionEntity.toJson());

      final String shopId = subscriptionFormData.shopId;

      final String? subscriptionId =
          await iSubscriptionServiceFireStoreDataSource.saveSubscription(
        subscription: subscriptionModel,
        shopId: shopId,
      );

      if (subscriptionId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(subscriptionId);
    } catch (e) {
      debugPrint(
          'SubscriptionRepositoryFireStoreDataSourceImpl | saveSubscription | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateSubscription(
      SubscriptionFormData subscriptionFormData) async {
    try {
      SubscriptionEntity subscriptionEntity =
          subscriptionFormData.subscriptionEntity;
      final SubscriptionModel subscriptionModel =
          SubscriptionModel.fromJson(subscriptionEntity.toJson());

      final String shopId = subscriptionFormData.shopId;

      bool isUpdated =
          await iSubscriptionServiceFireStoreDataSource.updateSubscription(
        subscription: subscriptionModel,
        shopId: shopId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'SubscriptionRepositoryFireStoreDataSourceImpl | updateSubscription | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteSubscription(
      SubscriptionDeleteData subscriptionDeleteData) async {
    try {
      String subscriptionId = subscriptionDeleteData.subscriptionId;

      String shopId = subscriptionDeleteData.shopId;

      bool hasDeleted =
          await iSubscriptionServiceFireStoreDataSource.deleteSubscription(
        subscriptionId: subscriptionId,
        shopId: shopId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'SubscriptionRepositoryFireStoreDataSourceImpl | deleteSubscription | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, SubscriptionEntity>> getSubscription(
      SubscriptionQuery subscriptionQuery) async {
    try {
      final String? subscriptionId = subscriptionQuery.subscriptionId;

      final String? shopId = subscriptionQuery.shopId;

      if (subscriptionId == null || shopId == null) {
        return const Left<FireStoreDbFailure, SubscriptionEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final SubscriptionEntity? subscription =
          await iSubscriptionServiceFireStoreDataSource.getSubscription(
        subscriptionId: subscriptionId,
        shopId: shopId,
      );

      if (subscription == null) {
        return const Left<DbFailure, SubscriptionEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, SubscriptionEntity>(subscription);
    } catch (e) {
      debugPrint(
          'SubscriptionRepositoryFireStoreDataSourceImpl | getSubscription | error: $e');
      return const Left<DbFailure, SubscriptionEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<SubscriptionEntity>>> getAllSubscriptions(
      SubscriptionListQuery subscriptionListQuery) async {
    try {
      final String? shopId = subscriptionListQuery.shopId;

      if (shopId == null) {
        return const Left<FireStoreDbFailure, List<SubscriptionEntity>>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }

      final List<SubscriptionEntity>? allSubscriptions =
          await iSubscriptionServiceFireStoreDataSource.getAllSubscriptions(
        shopId: shopId,
      );

      if (allSubscriptions != null) {
        return Right<IFailure, List<SubscriptionEntity>>(allSubscriptions);
      }

      return const Left<DbFailure, List<SubscriptionEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'SubscriptionRepositoryFireStoreDataSourceImpl | getAllSubscriptions | error: $e');
      return const Left<DbFailure, List<SubscriptionEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
