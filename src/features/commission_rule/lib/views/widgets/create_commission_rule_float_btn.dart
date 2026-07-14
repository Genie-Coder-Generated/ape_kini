import 'package:flutter/material.dart';
import 'package:commission_rule/views/screens/commission_rule_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:commission_rule/view_models/edit_commission_rule_cubit/edit_commission_rule_cubit.dart';

class CreateCommissionRuleFloatBtn extends StatelessWidget {
  const CreateCommissionRuleFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createCommissionRuleHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const CommissionRuleEditScreen(),
        onWillPop: () => context.read<EditCommissionRuleCubit>().clear(),
      ).show(),
    );
  }
}
