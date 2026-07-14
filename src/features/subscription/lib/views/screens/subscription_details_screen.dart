import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:subscription/views/widgets/create_subscription_float_btn.dart';

import 'package:subscription/views/widgets/subscription_details_app_bar.dart';

import 'package:subscription/views/widgets/build_subscription_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription/view_models/subscription_selection_cubit/subscription_selection_cubit.dart';

class SubscriptionDetailsScreen extends StatelessWidget {
  const SubscriptionDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<SubscriptionSelectionCubit>().unSelectSubscription(),
      child: Scaffold(
        appBar: const SubscriptionDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildSubscriptionDetails(),
        ),
        floatingActionButton: const CreateSubscriptionFloatBtn(),
      ),
    );
  }
}
