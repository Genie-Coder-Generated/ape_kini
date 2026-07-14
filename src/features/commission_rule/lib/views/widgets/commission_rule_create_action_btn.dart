import 'package:flutter/material.dart';
import 'package:commission_rule/views/widgets/commission_rule_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class CommissionRuleCreateActionBtn extends StatelessWidget {
  const CommissionRuleCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake CommissionRule List',
          child: const CommissionRuleListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
