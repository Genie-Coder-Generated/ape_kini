import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_form_data.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_delete_data.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_list_query.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_query.dart';

import '../../entities/subscription_plan_entity.dart';

abstract class ISubscriptionPlanRepository {
  Future<Either<IFailure, String>> saveSubscriptionPlan(
      SubscriptionPlanFormData subscriptionPlanFormData);
  Future<Either<IFailure, bool>> updateSubscriptionPlan(
      SubscriptionPlanFormData subscriptionPlanFormData);
  Future<Either<IFailure, bool>> deleteSubscriptionPlan(
      SubscriptionPlanDeleteData subscriptionPlanDeleteData);
  Future<Either<IFailure, SubscriptionPlanEntity>> getSubscriptionPlan(
      SubscriptionPlanQuery subscriptionPlanQuery);

  Future<Either<IFailure, List<SubscriptionPlanEntity>>>
      getAllSubscriptionPlans(
          SubscriptionPlanListQuery subscriptionPlanListQuery);
}
