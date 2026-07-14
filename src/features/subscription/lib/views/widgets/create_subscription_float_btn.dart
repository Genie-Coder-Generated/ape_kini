import 'package:flutter/material.dart';
import 'package:subscription/views/screens/subscription_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription/view_models/edit_subscription_cubit/edit_subscription_cubit.dart';

class CreateSubscriptionFloatBtn extends StatelessWidget {
  const CreateSubscriptionFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createSubscriptionHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const SubscriptionEditScreen(),
        onWillPop: () => context.read<EditSubscriptionCubit>().clear(),
      ).show(),
    );
  }
}
