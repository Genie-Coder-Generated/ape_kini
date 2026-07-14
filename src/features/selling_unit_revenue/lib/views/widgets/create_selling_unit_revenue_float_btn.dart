import 'package:flutter/material.dart';
import 'package:selling_unit_revenue/views/screens/selling_unit_revenue_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selling_unit_revenue/view_models/edit_selling_unit_revenue_cubit/edit_selling_unit_revenue_cubit.dart';

class CreateSellingUnitRevenueFloatBtn extends StatelessWidget {
  const CreateSellingUnitRevenueFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createSellingUnitRevenueHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const SellingUnitRevenueEditScreen(),
        onWillPop: () => context.read<EditSellingUnitRevenueCubit>().clear(),
      ).show(),
    );
  }
}
