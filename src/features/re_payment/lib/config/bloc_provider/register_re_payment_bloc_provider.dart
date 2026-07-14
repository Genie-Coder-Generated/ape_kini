import 'package:re_payment/view_models/re_payment_list_cubit/re_payment_list_cubit.dart';
import 'package:re_payment/view_models/re_payment_selection_cubit/re_payment_selection_cubit.dart';
import 'package:re_payment/view_models/edit_re_payment_cubit/edit_re_payment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:re_payment/re_payment.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:re_payment/view_models/save_re_payment_list_cubit/save_re_payment_list_cubit.dart';



abstract final class RePaymentBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- RePayment Bloc Provider ------
    BlocProvider<RePaymentSelectionCubit>.value(
      value: sl<RePaymentSelectionCubit>(),
    ),
    BlocProvider<EditRePaymentCubit>(
      create: (BuildContext context) => sl<EditRePaymentCubit>(),
    ),
    BlocProvider<RePaymentListCubit>(
      create: (BuildContext context) => sl<RePaymentListCubit>(),
    ),
    BlocProvider<SaveRePaymentListCubit>(
      create: (BuildContext context) => sl<SaveRePaymentListCubit>(),
    ),
    
  ];
}