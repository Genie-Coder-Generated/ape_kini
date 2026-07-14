import 'package:delivery_history/view_models/delivery_history_list_cubit/delivery_history_list_cubit.dart';
import 'package:delivery_history/view_models/delivery_history_selection_cubit/delivery_history_selection_cubit.dart';
import 'package:delivery_history/view_models/edit_delivery_history_cubit/edit_delivery_history_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_history/delivery_history.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:delivery_history/view_models/save_delivery_history_list_cubit/save_delivery_history_list_cubit.dart';



abstract final class DeliveryHistoryBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- DeliveryHistory Bloc Provider ------
    BlocProvider<DeliveryHistorySelectionCubit>.value(
      value: sl<DeliveryHistorySelectionCubit>(),
    ),
    BlocProvider<EditDeliveryHistoryCubit>(
      create: (BuildContext context) => sl<EditDeliveryHistoryCubit>(),
    ),
    BlocProvider<DeliveryHistoryListCubit>(
      create: (BuildContext context) => sl<DeliveryHistoryListCubit>(),
    ),
    BlocProvider<SaveDeliveryHistoryListCubit>(
      create: (BuildContext context) => sl<SaveDeliveryHistoryListCubit>(),
    ),
    
  ];
}