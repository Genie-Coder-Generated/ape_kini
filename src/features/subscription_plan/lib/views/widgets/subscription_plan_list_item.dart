import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:subscription_plan/view_models/subscription_plan_selection_cubit/subscription_plan_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';

class SubscriptionPlanListItem extends StatelessWidget {
  const SubscriptionPlanListItem({
    super.key,
    required this.subscriptionPlan,
  });

  final SubscriptionPlanEntity subscriptionPlan;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<SubscriptionPlanSelectionCubit>()
              .selectSubscriptionPlan(subscriptionPlanEntity: subscriptionPlan),
          contentPadding: const EdgeInsets.all(16.0),
          subtitle: Text(
            subscriptionPlan.description ?? 'Description',
            style: AppTextStyles.subtitle,
          ),
        ),
      ),
    );
  }
}
