import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:commission_rule/view_models/edit_commission_rule_cubit/edit_commission_rule_cubit.dart';
import 'package:commission_rule/view_models/commission_rule_selection_cubit/commission_rule_selection_cubit.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/views/widgets/commission_rule_edit_form.dart';

class CommissionRuleEditScreen extends StatelessWidget {
  const CommissionRuleEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CommissionRuleSelectionCubit,
        CommissionRuleSelectionState>(
      builder: (context, state) {
        final CommissionRuleEntity? commissionRule =
            _getSelectedCommissionRule(state);

        return WidgetInitializer<CommissionRuleEntity?>(
          args: commissionRule,
          onInit: (entity) =>
              context.read<EditCommissionRuleCubit>().initialize(entity),
          // CommissionRule Edit Form to Add or Update CommissionRule Info
          child: CommissionRuleEditForm(commissionRule: commissionRule),
        );
      },
    );
  }

  CommissionRuleEntity? _getSelectedCommissionRule(
      CommissionRuleSelectionState state) {
    return state is CommissionRuleSelected ? state.commissionRuleEntity : null;
  }
}
