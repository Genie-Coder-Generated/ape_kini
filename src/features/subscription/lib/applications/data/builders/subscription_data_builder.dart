import 'package:subscription/applications/data/models/subscription_delete_data.dart';
import 'package:subscription/applications/data/models/subscription_form_data.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';

import 'i_builder/i_subscription_data_builder.dart';

class SubscriptionDataBuilder implements ISubscriptionDataBuilder {
  const SubscriptionDataBuilder();

  @override
  SubscriptionFormData? buildFormData({
    required SubscriptionEntity? subscriptionEntity,
    required String? shopId,
  }) {
    if (subscriptionEntity == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return SubscriptionFormData(
      subscriptionEntity: subscriptionEntity,
      shopId: shopId,
    );
  }

  @override
  SubscriptionDeleteData? buildDeleteData({
    required String? subscriptionId,
    required String? shopId,
  }) {
    if (subscriptionId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return SubscriptionDeleteData(
      subscriptionId: subscriptionId,
      shopId: shopId,
    );
  }
}
