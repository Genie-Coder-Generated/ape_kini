import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:subscription_plan/views/widgets/create_subscription_plan_float_btn.dart';

import 'package:subscription_plan/views/widgets/subscription_plan_app_bar.dart';

import 'package:subscription_plan/views/widgets/subscription_plan_list_loader.dart';

class SubscriptionPlanScreen extends StatelessWidget {
  const SubscriptionPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SubscriptionPlanAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const SubscriptionPlanListLoader(),
      ),
      floatingActionButton: const CreateSubscriptionPlanFloatBtn(),
    );
  }
}
