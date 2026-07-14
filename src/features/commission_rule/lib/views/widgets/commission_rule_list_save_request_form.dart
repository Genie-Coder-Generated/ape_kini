import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:commission_rule/assets/mock_data/fake_commission_rule_data.dart';
import 'package:commission_rule/view_models/save_commission_rule_list_cubit/save_commission_rule_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class CommissionRuleListSaveRequestForm extends StatelessWidget {
  const CommissionRuleListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveCommissionRuleListCubit>()
            .saveCommissionRules(commissionRules: fakeCommissionRules),
      ),
    );
  }
}
