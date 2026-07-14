import 'package:subscription/applications/data/models/subscription_delete_data.dart';
import 'package:subscription/applications/data/models/subscription_form_data.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';

abstract class ISubscriptionDataBuilder {
  /// Builds form data for saving or updating
  SubscriptionFormData? buildFormData({
    required SubscriptionEntity? subscriptionEntity,
    required String? shopId,
  });

  /// Builds delete request data
  SubscriptionDeleteData? buildDeleteData({
    required String? subscriptionId,
    required String? shopId,
  });
}
