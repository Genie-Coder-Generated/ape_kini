import 'package:payment_transaction/view_models/payment_transaction_list_cubit/payment_transaction_list_cubit.dart';
import 'package:payment_transaction/view_models/payment_transaction_selection_cubit/payment_transaction_selection_cubit.dart';
import 'package:payment_transaction/view_models/edit_payment_transaction_cubit/edit_payment_transaction_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_transaction/payment_transaction.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:payment_transaction/view_models/save_payment_transaction_list_cubit/save_payment_transaction_list_cubit.dart';



abstract final class PaymentTransactionBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- PaymentTransaction Bloc Provider ------
    BlocProvider<PaymentTransactionSelectionCubit>.value(
      value: sl<PaymentTransactionSelectionCubit>(),
    ),
    BlocProvider<EditPaymentTransactionCubit>(
      create: (BuildContext context) => sl<EditPaymentTransactionCubit>(),
    ),
    BlocProvider<PaymentTransactionListCubit>(
      create: (BuildContext context) => sl<PaymentTransactionListCubit>(),
    ),
    BlocProvider<SavePaymentTransactionListCubit>(
      create: (BuildContext context) => sl<SavePaymentTransactionListCubit>(),
    ),
    
  ];
}