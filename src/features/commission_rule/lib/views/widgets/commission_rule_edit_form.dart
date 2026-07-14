import 'package:flutter/material.dart';
import 'package:commission_rule/constants/commission_rule_txt_const.dart';
import 'commission_rule_text_field.dart';
import 'commission_rule_form_submit_button.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/view_models/edit_commission_rule_cubit/edit_commission_rule_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class CommissionRuleEditForm extends StatelessWidget {
  const CommissionRuleEditForm({super.key, this.commissionRule});

  final CommissionRuleEntity? commissionRule;

  @override
  Widget build(BuildContext context) {
    final editCommissionRuleCubit = context.read<EditCommissionRuleCubit>();
    final formKey = editCommissionRuleCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditCommissionRuleCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editCommissionRuleCubit.state.isUpdate ||
                      commissionRule?.id != null
                  ? CommissionRuleTxtConst.updateCommissionRule
                  : CommissionRuleTxtConst.newCommissionRule,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- CommissionRule Name input Field -------
            CommissionRuleTextField(
              labelText: CommissionRuleTxtConst.commissionRuleName,
              hintText: CommissionRuleTxtConst.enterCommissionRuleName,
              fieldCubit: editCommissionRuleCubit.nameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- CommissionRule Description input Field -------
            CommissionRuleTextField(
              labelText: CommissionRuleTxtConst.commissionRuleDescription,
              hintText: CommissionRuleTxtConst.enterCommissionRuleDescription,
              fieldCubit: editCommissionRuleCubit.descriptionFieldCubit,
            ),

            // ----- CommissionRule Commission Percent input Field -------
            CommissionRuleTextField(
              labelText: CommissionRuleTxtConst.commissionRuleCommissionPercent,
              hintText:
                  CommissionRuleTxtConst.enterCommissionRuleCommissionPercent,
              fieldCubit: editCommissionRuleCubit.commissionPercentFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- CommissionRule Min Amount input Field -------
            CommissionRuleTextField(
              labelText: CommissionRuleTxtConst.commissionRuleMinAmount,
              hintText: CommissionRuleTxtConst.enterCommissionRuleMinAmount,
              fieldCubit: editCommissionRuleCubit.minAmountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- CommissionRule Max Amount input Field -------
            CommissionRuleTextField(
              labelText: CommissionRuleTxtConst.commissionRuleMaxAmount,
              hintText: CommissionRuleTxtConst.enterCommissionRuleMaxAmount,
              fieldCubit: editCommissionRuleCubit.maxAmountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- CommissionRule Is Active Switch Button -------
            AppSwitchCard(
              title: CommissionRuleTxtConst.setCommissionRuleIsActive,
              activeTxt: CommissionRuleTxtConst.commissionRuleIsActive,
              disableTxt: CommissionRuleTxtConst.commissionRuleNotIsActive,
              onChanged: (bool value) => context
                  .read<EditCommissionRuleCubit>()
                  .isActiveSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditCommissionRuleCubit>()
                  .isActiveSwitchCubit
                  .state
                  .value,
            ),

            const SizedBox(height: 8),

            CommissionRuleFormSubmitButton(
                commissionRuleId: commissionRule?.id),
          ],
        ),
      ),
    );
  }
}
