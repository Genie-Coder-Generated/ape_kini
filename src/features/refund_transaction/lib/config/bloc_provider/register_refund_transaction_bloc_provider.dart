import 'package:refund_transaction/view_models/refund_transaction_list_cubit/refund_transaction_list_cubit.dart';
import 'package:refund_transaction/view_models/refund_transaction_selection_cubit/refund_transaction_selection_cubit.dart';
import 'package:refund_transaction/view_models/edit_refund_transaction_cubit/edit_refund_transaction_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:refund_transaction/refund_transaction.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:refund_transaction/view_models/save_refund_transaction_list_cubit/save_refund_transaction_list_cubit.dart';


import 'package:refund_transaction/view_models/refund_transaction_search_cubit/refund_transaction_search_cubit.dart';


abstract final class RefundTransactionBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- RefundTransaction Bloc Provider ------
    BlocProvider<RefundTransactionSelectionCubit>.value(
      value: sl<RefundTransactionSelectionCubit>(),
    ),
    BlocProvider<EditRefundTransactionCubit>(
      create: (BuildContext context) => sl<EditRefundTransactionCubit>(),
    ),
    BlocProvider<RefundTransactionListCubit>(
      create: (BuildContext context) => sl<RefundTransactionListCubit>(),
    ),
    BlocProvider<SaveRefundTransactionListCubit>(
      create: (BuildContext context) => sl<SaveRefundTransactionListCubit>(),
    ),
    
    BlocProvider<RefundTransactionSearchCubit>(
      create: (BuildContext context) => sl<RefundTransactionSearchCubit>(),
    ),
    
  ];
}