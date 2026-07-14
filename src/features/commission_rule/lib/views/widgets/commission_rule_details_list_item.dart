import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/view_models/commission_rule_selection_cubit/commission_rule_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class CommissionRuleDetailsListItem extends StatelessWidget {
  const CommissionRuleDetailsListItem({
    super.key,
    required this.commissionRule,
  });

  final CommissionRuleEntity commissionRule;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<CommissionRuleSelectionCubit>()
          .selectCommissionRule(commissionRuleEntity: commissionRule),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      commissionRule.name ?? 'Name',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      commissionRule.description ?? 'Description',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                commissionRule.commissionPercent?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
