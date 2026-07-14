import 'package:flutter/material.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:commission_rule/views/widgets/commission_rule_list_item.dart';

class CommissionRuleListBuilder extends StatelessWidget {
  const CommissionRuleListBuilder({super.key, required this.commissionRules});

  final List<CommissionRuleEntity> commissionRules;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<CommissionRuleEntity>(
      listData: commissionRules,
      child: (CommissionRuleEntity commissionRule) =>
          CommissionRuleListItem(commissionRule: commissionRule),
    );
  }
}
