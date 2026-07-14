import 'package:flutter/material.dart';
import 'package:cash/views/screens/cash_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cash/view_models/edit_cash_cubit/edit_cash_cubit.dart';

class CreateCashFloatBtn extends StatelessWidget {
  const CreateCashFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createCashHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const CashEditScreen(),
        onWillPop: () => context.read<EditCashCubit>().clear(),
      ).show(),
    );
  }
}
