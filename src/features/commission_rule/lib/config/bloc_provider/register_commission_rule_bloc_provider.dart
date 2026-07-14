import 'package:commission_rule/view_models/commission_rule_list_cubit/commission_rule_list_cubit.dart';
import 'package:commission_rule/view_models/commission_rule_selection_cubit/commission_rule_selection_cubit.dart';
import 'package:commission_rule/view_models/edit_commission_rule_cubit/edit_commission_rule_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:commission_rule/commission_rule.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:commission_rule/view_models/save_commission_rule_list_cubit/save_commission_rule_list_cubit.dart';



abstract final class CommissionRuleBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- CommissionRule Bloc Provider ------
    BlocProvider<CommissionRuleSelectionCubit>.value(
      value: sl<CommissionRuleSelectionCubit>(),
    ),
    BlocProvider<EditCommissionRuleCubit>(
      create: (BuildContext context) => sl<EditCommissionRuleCubit>(),
    ),
    BlocProvider<CommissionRuleListCubit>(
      create: (BuildContext context) => sl<CommissionRuleListCubit>(),
    ),
    BlocProvider<SaveCommissionRuleListCubit>(
      create: (BuildContext context) => sl<SaveCommissionRuleListCubit>(),
    ),
    
  ];
}