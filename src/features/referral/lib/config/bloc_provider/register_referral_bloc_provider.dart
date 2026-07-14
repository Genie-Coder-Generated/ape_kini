import 'package:referral/view_models/referral_list_cubit/referral_list_cubit.dart';
import 'package:referral/view_models/referral_selection_cubit/referral_selection_cubit.dart';
import 'package:referral/view_models/edit_referral_cubit/edit_referral_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:referral/referral.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:referral/view_models/save_referral_list_cubit/save_referral_list_cubit.dart';



abstract final class ReferralBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Referral Bloc Provider ------
    BlocProvider<ReferralSelectionCubit>.value(
      value: sl<ReferralSelectionCubit>(),
    ),
    BlocProvider<EditReferralCubit>(
      create: (BuildContext context) => sl<EditReferralCubit>(),
    ),
    BlocProvider<ReferralListCubit>(
      create: (BuildContext context) => sl<ReferralListCubit>(),
    ),
    BlocProvider<SaveReferralListCubit>(
      create: (BuildContext context) => sl<SaveReferralListCubit>(),
    ),
    
  ];
}