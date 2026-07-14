import 'package:subscription_plan/view_models/subscription_plan_list_cubit/subscription_plan_list_cubit.dart';
import 'package:subscription_plan/view_models/subscription_plan_selection_cubit/subscription_plan_selection_cubit.dart';
import 'package:subscription_plan/view_models/edit_subscription_plan_cubit/edit_subscription_plan_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription_plan/subscription_plan.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:subscription_plan/view_models/save_subscription_plan_list_cubit/save_subscription_plan_list_cubit.dart';



abstract final class SubscriptionPlanBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- SubscriptionPlan Bloc Provider ------
    BlocProvider<SubscriptionPlanSelectionCubit>.value(
      value: sl<SubscriptionPlanSelectionCubit>(),
    ),
    BlocProvider<EditSubscriptionPlanCubit>(
      create: (BuildContext context) => sl<EditSubscriptionPlanCubit>(),
    ),
    BlocProvider<SubscriptionPlanListCubit>(
      create: (BuildContext context) => sl<SubscriptionPlanListCubit>(),
    ),
    BlocProvider<SaveSubscriptionPlanListCubit>(
      create: (BuildContext context) => sl<SaveSubscriptionPlanListCubit>(),
    ),
    
  ];
}