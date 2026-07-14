import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/view_models/commission_rule_selection_cubit/commission_rule_selection_cubit.dart';
import 'package:commission_rule/view_models/edit_commission_rule_cubit/edit_commission_rule_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:commission_rule/constants/commission_rule_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildCommissionRuleDetails extends StatelessWidget {
  const BuildCommissionRuleDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CommissionRuleSelectionCubit,
        CommissionRuleSelectionState>(
      builder: (context, state) {
        if (state is CommissionRuleSelected) {
          final CommissionRuleEntity commissionRule =
              state.commissionRuleEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- CommissionRule Name Info -------
              Text(commissionRule.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),

              // ----- CommissionRule Description Info -------
              Text(commissionRule.description ?? 'No description Available',
                  style: AppTextStyles.titleLarge),

              // ----- CommissionRule CommissionPercent Info -------
              Text(commissionRule.commissionPercent.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- CommissionRule MinAmount Info -------
              Text(commissionRule.minAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- CommissionRule MaxAmount Info -------
              Text(commissionRule.maxAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- CommissionRule IsActive Switch Button -------
              AppSwitchCard(
                title: CommissionRuleTxtConst.setCommissionRuleIsActive,
                activeTxt: CommissionRuleTxtConst.commissionRuleIsActive,
                disableTxt: CommissionRuleTxtConst.commissionRuleNotIsActive,
                onChanged: (bool isActive) => context
                    .read<EditCommissionRuleCubit>()
                    .isActiveSwitchCubit
                    .onChanged(isActive),
                initSwitched: context
                    .read<EditCommissionRuleCubit>()
                    .isActiveSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No commissionRule selected.');
        }
      },
    );
  }
}
