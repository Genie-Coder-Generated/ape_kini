import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:subscription/applications/data/models/subscription_form_data.dart';
import 'package:subscription/applications/data/models/subscription_delete_data.dart';
import 'package:subscription/applications/data/models/subscription_list_query.dart';
import 'package:subscription/applications/data/models/subscription_query.dart';

import '../../entities/subscription_entity.dart';

abstract class ISubscriptionRepository {
  Future<Either<IFailure, String>> saveSubscription(
      SubscriptionFormData subscriptionFormData);
  Future<Either<IFailure, bool>> updateSubscription(
      SubscriptionFormData subscriptionFormData);
  Future<Either<IFailure, bool>> deleteSubscription(
      SubscriptionDeleteData subscriptionDeleteData);
  Future<Either<IFailure, SubscriptionEntity>> getSubscription(
      SubscriptionQuery subscriptionQuery);

  Future<Either<IFailure, List<SubscriptionEntity>>> getAllSubscriptions(
      SubscriptionListQuery subscriptionListQuery);
}
