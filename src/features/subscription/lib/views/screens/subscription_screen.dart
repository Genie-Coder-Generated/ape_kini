import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:subscription/views/widgets/create_subscription_float_btn.dart';

import 'package:subscription/views/widgets/subscription_app_bar.dart';

import 'package:subscription/views/widgets/subscription_list_loader.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SubscriptionAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const SubscriptionListLoader(),
      ),
      floatingActionButton: const CreateSubscriptionFloatBtn(),
    );
  }
}
