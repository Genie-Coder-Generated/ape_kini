import 'package:flutter/material.dart';
import 'package:revenue/views/screens/revenue_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revenue/view_models/edit_revenue_cubit/edit_revenue_cubit.dart';

class CreateRevenueFloatBtn extends StatelessWidget {
  const CreateRevenueFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createRevenueHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const RevenueEditScreen(),
        onWillPop: () => context.read<EditRevenueCubit>().clear(),
      ).show(),
    );
  }
}
