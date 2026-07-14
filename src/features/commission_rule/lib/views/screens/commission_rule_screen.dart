import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:commission_rule/views/widgets/create_commission_rule_float_btn.dart';

import 'package:commission_rule/views/widgets/commission_rule_app_bar.dart';

import 'package:commission_rule/views/widgets/commission_rule_list_loader.dart';

class CommissionRuleScreen extends StatelessWidget {
  const CommissionRuleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommissionRuleAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const CommissionRuleListLoader(),
      ),
      floatingActionButton: const CreateCommissionRuleFloatBtn(),
    );
  }
}
