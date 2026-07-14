import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription_plan/assets/mock_data/fake_subscription_plan_data.dart';
import 'package:subscription_plan/view_models/save_subscription_plan_list_cubit/save_subscription_plan_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class SubscriptionPlanListSaveRequestForm extends StatelessWidget {
  const SubscriptionPlanListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveSubscriptionPlanListCubit>()
            .saveSubscriptionPlans(subscriptionPlans: fakeSubscriptionPlans),
      ),
    );
  }
}
