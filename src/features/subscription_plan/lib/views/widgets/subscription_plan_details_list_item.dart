import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:subscription_plan/view_models/subscription_plan_selection_cubit/subscription_plan_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';

class SubscriptionPlanDetailsListItem extends StatelessWidget {
  const SubscriptionPlanDetailsListItem({
    super.key,
    required this.subscriptionPlan,
  });

  final SubscriptionPlanEntity subscriptionPlan;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<SubscriptionPlanSelectionCubit>()
          .selectSubscriptionPlan(subscriptionPlanEntity: subscriptionPlan),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subscriptionPlan.description ?? 'Description',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
