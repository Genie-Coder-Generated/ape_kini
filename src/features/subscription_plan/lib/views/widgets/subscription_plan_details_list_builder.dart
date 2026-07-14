import 'package:flutter/material.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:subscription_plan/views/widgets/subscription_plan_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class SubscriptionPlanDetailsListBuilder extends StatelessWidget {
  const SubscriptionPlanDetailsListBuilder(
      {super.key, required this.subscriptionPlans});

  final List<SubscriptionPlanEntity> subscriptionPlans;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<SubscriptionPlanEntity>(
      child: Column(
        children: subscriptionPlans
            .map((SubscriptionPlanEntity subscriptionPlan) =>
                SubscriptionPlanDetailsListItem(
                    subscriptionPlan: subscriptionPlan))
            .toList(),
      ),
    );
  }
}
