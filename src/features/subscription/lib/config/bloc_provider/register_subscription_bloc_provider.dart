import 'package:subscription/view_models/subscription_list_cubit/subscription_list_cubit.dart';
import 'package:subscription/view_models/subscription_selection_cubit/subscription_selection_cubit.dart';
import 'package:subscription/view_models/edit_subscription_cubit/edit_subscription_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription/subscription.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:subscription/view_models/save_subscription_list_cubit/save_subscription_list_cubit.dart';



abstract final class SubscriptionBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Subscription Bloc Provider ------
    BlocProvider<SubscriptionSelectionCubit>.value(
      value: sl<SubscriptionSelectionCubit>(),
    ),
    BlocProvider<EditSubscriptionCubit>(
      create: (BuildContext context) => sl<EditSubscriptionCubit>(),
    ),
    BlocProvider<SubscriptionListCubit>(
      create: (BuildContext context) => sl<SubscriptionListCubit>(),
    ),
    BlocProvider<SaveSubscriptionListCubit>(
      create: (BuildContext context) => sl<SaveSubscriptionListCubit>(),
    ),
    
  ];
}