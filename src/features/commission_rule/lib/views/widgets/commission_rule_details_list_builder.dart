import 'package:flutter/material.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/views/widgets/commission_rule_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class CommissionRuleDetailsListBuilder extends StatelessWidget {
  const CommissionRuleDetailsListBuilder(
      {super.key, required this.commissionRules});

  final List<CommissionRuleEntity> commissionRules;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<CommissionRuleEntity>(
      child: Column(
        children: commissionRules
            .map((CommissionRuleEntity commissionRule) =>
                CommissionRuleDetailsListItem(commissionRule: commissionRule))
            .toList(),
      ),
    );
  }
}
