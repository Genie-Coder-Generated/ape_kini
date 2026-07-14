import 'package:sell_transaction/view_models/sell_transaction_list_cubit/sell_transaction_list_cubit.dart';
import 'package:sell_transaction/view_models/sell_transaction_selection_cubit/sell_transaction_selection_cubit.dart';
import 'package:sell_transaction/view_models/edit_sell_transaction_cubit/edit_sell_transaction_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_transaction/sell_transaction.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:sell_transaction/view_models/save_sell_transaction_list_cubit/save_sell_transaction_list_cubit.dart';


import 'package:sell_transaction/view_models/sell_transaction_search_cubit/sell_transaction_search_cubit.dart';


abstract final class SellTransactionBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- SellTransaction Bloc Provider ------
    BlocProvider<SellTransactionSelectionCubit>.value(
      value: sl<SellTransactionSelectionCubit>(),
    ),
    BlocProvider<EditSellTransactionCubit>(
      create: (BuildContext context) => sl<EditSellTransactionCubit>(),
    ),
    BlocProvider<SellTransactionListCubit>(
      create: (BuildContext context) => sl<SellTransactionListCubit>(),
    ),
    BlocProvider<SaveSellTransactionListCubit>(
      create: (BuildContext context) => sl<SaveSellTransactionListCubit>(),
    ),
    
    BlocProvider<SellTransactionSearchCubit>(
      create: (BuildContext context) => sl<SellTransactionSearchCubit>(),
    ),
    
  ];
}