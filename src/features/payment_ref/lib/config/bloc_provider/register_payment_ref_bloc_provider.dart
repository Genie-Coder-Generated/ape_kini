import 'package:payment_ref/view_models/payment_ref_list_cubit/payment_ref_list_cubit.dart';
import 'package:payment_ref/view_models/payment_ref_selection_cubit/payment_ref_selection_cubit.dart';
import 'package:payment_ref/view_models/edit_payment_ref_cubit/edit_payment_ref_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_ref/payment_ref.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:payment_ref/view_models/save_payment_ref_list_cubit/save_payment_ref_list_cubit.dart';



abstract final class PaymentRefBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- PaymentRef Bloc Provider ------
    BlocProvider<PaymentRefSelectionCubit>.value(
      value: sl<PaymentRefSelectionCubit>(),
    ),
    BlocProvider<EditPaymentRefCubit>(
      create: (BuildContext context) => sl<EditPaymentRefCubit>(),
    ),
    BlocProvider<PaymentRefListCubit>(
      create: (BuildContext context) => sl<PaymentRefListCubit>(),
    ),
    BlocProvider<SavePaymentRefListCubit>(
      create: (BuildContext context) => sl<SavePaymentRefListCubit>(),
    ),
    
  ];
}