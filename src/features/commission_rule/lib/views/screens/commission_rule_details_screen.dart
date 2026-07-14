import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:commission_rule/views/widgets/create_commission_rule_float_btn.dart';

import 'package:commission_rule/views/widgets/commission_rule_details_app_bar.dart';

import 'package:commission_rule/views/widgets/build_commission_rule_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:commission_rule/view_models/commission_rule_selection_cubit/commission_rule_selection_cubit.dart';

class CommissionRuleDetailsScreen extends StatelessWidget {
  const CommissionRuleDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<CommissionRuleSelectionCubit>().unSelectCommissionRule(),
      child: Scaffold(
        appBar: const CommissionRuleDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildCommissionRuleDetails(),
        ),
        floatingActionButton: const CreateCommissionRuleFloatBtn(),
      ),
    );
  }
}
