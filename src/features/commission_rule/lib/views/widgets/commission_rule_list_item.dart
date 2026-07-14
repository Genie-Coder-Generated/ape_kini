import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/view_models/commission_rule_selection_cubit/commission_rule_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class CommissionRuleListItem extends StatelessWidget {
  const CommissionRuleListItem({super.key, required this.commissionRule});

  final CommissionRuleEntity commissionRule;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          onTap: () => context
              .read<CommissionRuleSelectionCubit>()
              .selectCommissionRule(commissionRuleEntity: commissionRule),
          title: Text(
            commissionRule.name ?? 'Name',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            commissionRule.description ?? 'Description',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            commissionRule.commissionPercent?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
