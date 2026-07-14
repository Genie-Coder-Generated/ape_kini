import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_form_data.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_delete_data.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_list_query.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_query.dart';
import 'package:subscription_plan/data/data_sources/fire_store_data_sources/i_data_sources/i_subscription_plan_service_fire_store_data_source.dart';

import '../../data/models/subscription_plan_model.dart';
import '../entities/subscription_plan_entity.dart';
import 'i_repositories/i_subscription_plan_repository.dart';

class SubscriptionPlanRepositoryFireStoreDataSourceImpl
    implements ISubscriptionPlanRepository {
  SubscriptionPlanRepositoryFireStoreDataSourceImpl(
      {required this.iSubscriptionPlanServiceFireStoreDataSource});

  final ISubscriptionPlanServiceFireStoreDataSource
      iSubscriptionPlanServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveSubscriptionPlan(
      SubscriptionPlanFormData subscriptionPlanFormData) async {
    try {
      SubscriptionPlanEntity subscriptionPlanEntity =
          subscriptionPlanFormData.subscriptionPlanEntity;
      final SubscriptionPlanModel subscriptionPlanModel =
          SubscriptionPlanModel.fromJson(subscriptionPlanEntity.toJson());

      final String? subscriptionPlanId =
          await iSubscriptionPlanServiceFireStoreDataSource
              .saveSubscriptionPlan(
        subscriptionPlan: subscriptionPlanModel,
      );

      if (subscriptionPlanId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(subscriptionPlanId);
    } catch (e) {
      debugPrint(
          'SubscriptionPlanRepositoryFireStoreDataSourceImpl | saveSubscriptionPlan | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateSubscriptionPlan(
      SubscriptionPlanFormData subscriptionPlanFormData) async {
    try {
      SubscriptionPlanEntity subscriptionPlanEntity =
          subscriptionPlanFormData.subscriptionPlanEntity;
      final SubscriptionPlanModel subscriptionPlanModel =
          SubscriptionPlanModel.fromJson(subscriptionPlanEntity.toJson());

      bool isUpdated = await iSubscriptionPlanServiceFireStoreDataSource
          .updateSubscriptionPlan(
        subscriptionPlan: subscriptionPlanModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'SubscriptionPlanRepositoryFireStoreDataSourceImpl | updateSubscriptionPlan | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteSubscriptionPlan(
      SubscriptionPlanDeleteData subscriptionPlanDeleteData) async {
    try {
      String subscriptionPlanId = subscriptionPlanDeleteData.subscriptionPlanId;

      bool hasDeleted = await iSubscriptionPlanServiceFireStoreDataSource
          .deleteSubscriptionPlan(
        subscriptionPlanId: subscriptionPlanId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'SubscriptionPlanRepositoryFireStoreDataSourceImpl | deleteSubscriptionPlan | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, SubscriptionPlanEntity>> getSubscriptionPlan(
      SubscriptionPlanQuery subscriptionPlanQuery) async {
    try {
      final String? subscriptionPlanId =
          subscriptionPlanQuery.subscriptionPlanId;

      if (subscriptionPlanId == null) {
        return const Left<FireStoreDbFailure, SubscriptionPlanEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final SubscriptionPlanEntity? subscriptionPlan =
          await iSubscriptionPlanServiceFireStoreDataSource.getSubscriptionPlan(
        subscriptionPlanId: subscriptionPlanId,
      );

      if (subscriptionPlan == null) {
        return const Left<DbFailure, SubscriptionPlanEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, SubscriptionPlanEntity>(subscriptionPlan);
    } catch (e) {
      debugPrint(
          'SubscriptionPlanRepositoryFireStoreDataSourceImpl | getSubscriptionPlan | error: $e');
      return const Left<DbFailure, SubscriptionPlanEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<SubscriptionPlanEntity>>>
      getAllSubscriptionPlans(
          SubscriptionPlanListQuery subscriptionPlanListQuery) async {
    try {
      final List<SubscriptionPlanEntity>? allSubscriptionPlans =
          await iSubscriptionPlanServiceFireStoreDataSource
              .getAllSubscriptionPlans();

      if (allSubscriptionPlans != null) {
        return Right<IFailure, List<SubscriptionPlanEntity>>(
            allSubscriptionPlans);
      }

      return const Left<DbFailure, List<SubscriptionPlanEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'SubscriptionPlanRepositoryFireStoreDataSourceImpl | getAllSubscriptionPlans | error: $e');
      return const Left<DbFailure, List<SubscriptionPlanEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
