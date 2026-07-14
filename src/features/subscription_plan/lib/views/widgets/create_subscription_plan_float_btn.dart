import 'package:flutter/material.dart';
import 'package:subscription_plan/views/screens/subscription_plan_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription_plan/view_models/edit_subscription_plan_cubit/edit_subscription_plan_cubit.dart';

class CreateSubscriptionPlanFloatBtn extends StatelessWidget {
  const CreateSubscriptionPlanFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createSubscriptionPlanHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const SubscriptionPlanEditScreen(),
        onWillPop: () => context.read<EditSubscriptionPlanCubit>().clear(),
      ).show(),
    );
  }
}
