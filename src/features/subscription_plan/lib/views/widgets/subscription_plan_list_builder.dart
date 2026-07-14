import 'package:flutter/material.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:subscription_plan/views/widgets/subscription_plan_list_item.dart';

class SubscriptionPlanListBuilder extends StatelessWidget {
  const SubscriptionPlanListBuilder(
      {super.key, required this.subscriptionPlans});

  final List<SubscriptionPlanEntity> subscriptionPlans;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<SubscriptionPlanEntity>(
      listData: subscriptionPlans,
      child: (SubscriptionPlanEntity subscriptionPlan) =>
          SubscriptionPlanListItem(subscriptionPlan: subscriptionPlan),
    );
  }
}
