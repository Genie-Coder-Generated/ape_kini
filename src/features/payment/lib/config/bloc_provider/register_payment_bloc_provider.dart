import 'package:payment/view_models/payment_list_cubit/payment_list_cubit.dart';
import 'package:payment/view_models/payment_selection_cubit/payment_selection_cubit.dart';
import 'package:payment/view_models/edit_payment_cubit/edit_payment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment/payment.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:payment/view_models/save_payment_list_cubit/save_payment_list_cubit.dart';



abstract final class PaymentBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Payment Bloc Provider ------
    BlocProvider<PaymentSelectionCubit>.value(
      value: sl<PaymentSelectionCubit>(),
    ),
    BlocProvider<EditPaymentCubit>(
      create: (BuildContext context) => sl<EditPaymentCubit>(),
    ),
    BlocProvider<PaymentListCubit>(
      create: (BuildContext context) => sl<PaymentListCubit>(),
    ),
    BlocProvider<SavePaymentListCubit>(
      create: (BuildContext context) => sl<SavePaymentListCubit>(),
    ),
    
  ];
}