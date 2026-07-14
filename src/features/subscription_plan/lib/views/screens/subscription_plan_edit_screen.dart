import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription_plan/view_models/edit_subscription_plan_cubit/edit_subscription_plan_cubit.dart';
import 'package:subscription_plan/view_models/subscription_plan_selection_cubit/subscription_plan_selection_cubit.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:subscription_plan/views/widgets/subscription_plan_edit_form.dart';

class SubscriptionPlanEditScreen extends StatelessWidget {
  const SubscriptionPlanEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubscriptionPlanSelectionCubit,
        SubscriptionPlanSelectionState>(
      builder: (context, state) {
        final SubscriptionPlanEntity? subscriptionPlan =
            _getSelectedSubscriptionPlan(state);

        return WidgetInitializer<SubscriptionPlanEntity?>(
          args: subscriptionPlan,
          onInit: (entity) =>
              context.read<EditSubscriptionPlanCubit>().initialize(entity),
          // SubscriptionPlan Edit Form to Add or Update SubscriptionPlan Info
          child: SubscriptionPlanEditForm(subscriptionPlan: subscriptionPlan),
        );
      },
    );
  }

  SubscriptionPlanEntity? _getSelectedSubscriptionPlan(
      SubscriptionPlanSelectionState state) {
    return state is SubscriptionPlanSelected
        ? state.subscriptionPlanEntity
        : null;
  }
}
