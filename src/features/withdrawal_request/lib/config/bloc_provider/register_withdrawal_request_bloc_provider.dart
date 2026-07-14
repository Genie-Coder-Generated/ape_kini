import 'package:withdrawal_request/view_models/withdrawal_request_list_cubit/withdrawal_request_list_cubit.dart';
import 'package:withdrawal_request/view_models/withdrawal_request_selection_cubit/withdrawal_request_selection_cubit.dart';
import 'package:withdrawal_request/view_models/edit_withdrawal_request_cubit/edit_withdrawal_request_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:withdrawal_request/withdrawal_request.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:withdrawal_request/view_models/save_withdrawal_request_list_cubit/save_withdrawal_request_list_cubit.dart';



abstract final class WithdrawalRequestBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- WithdrawalRequest Bloc Provider ------
    BlocProvider<WithdrawalRequestSelectionCubit>.value(
      value: sl<WithdrawalRequestSelectionCubit>(),
    ),
    BlocProvider<EditWithdrawalRequestCubit>(
      create: (BuildContext context) => sl<EditWithdrawalRequestCubit>(),
    ),
    BlocProvider<WithdrawalRequestListCubit>(
      create: (BuildContext context) => sl<WithdrawalRequestListCubit>(),
    ),
    BlocProvider<SaveWithdrawalRequestListCubit>(
      create: (BuildContext context) => sl<SaveWithdrawalRequestListCubit>(),
    ),
    
  ];
}