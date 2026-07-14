import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:subscription_plan/views/widgets/create_subscription_plan_float_btn.dart';

import 'package:subscription_plan/views/widgets/subscription_plan_details_app_bar.dart';

import 'package:subscription_plan/views/widgets/build_subscription_plan_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription_plan/view_models/subscription_plan_selection_cubit/subscription_plan_selection_cubit.dart';

class SubscriptionPlanDetailsScreen extends StatelessWidget {
  const SubscriptionPlanDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<SubscriptionPlanSelectionCubit>()
          .unSelectSubscriptionPlan(),
      child: Scaffold(
        appBar: const SubscriptionPlanDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildSubscriptionPlanDetails(),
        ),
        floatingActionButton: const CreateSubscriptionPlanFloatBtn(),
      ),
    );
  }
}
