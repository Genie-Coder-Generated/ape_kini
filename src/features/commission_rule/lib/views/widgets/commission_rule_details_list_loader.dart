import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/view_models/commission_rule_list_cubit/commission_rule_list_cubit.dart';
import 'package:commission_rule/views/widgets/commission_rule_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class CommissionRuleDetailsListLoader extends StatelessWidget {
  const CommissionRuleDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CommissionRuleListCubit, CommissionRuleListState>(
        bloc: context.read<CommissionRuleListCubit>()..loadAllCommissionRules(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is CommissionRuleListLoaded) {
            final List<CommissionRuleEntity> commissionRules =
                state.commissionRuleList;
            debugPrint(
                'CommissionRuleList | commissionRules length: ${commissionRules.length}');

            return CommissionRuleDetailsListBuilder(
                commissionRules: commissionRules);
          } else if (state is CommissionRuleListLoading) {
            return const BuildLoading();
          } else if (state is CommissionRuleListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No CommissionRule Available.');
          }
        });
  }
}
