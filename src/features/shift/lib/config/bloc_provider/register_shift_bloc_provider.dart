import 'package:shift/view_models/shift_list_cubit/shift_list_cubit.dart';
import 'package:shift/view_models/shift_selection_cubit/shift_selection_cubit.dart';
import 'package:shift/view_models/edit_shift_cubit/edit_shift_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shift/shift.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:shift/view_models/save_shift_list_cubit/save_shift_list_cubit.dart';



abstract final class ShiftBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Shift Bloc Provider ------
    BlocProvider<ShiftSelectionCubit>.value(
      value: sl<ShiftSelectionCubit>(),
    ),
    BlocProvider<EditShiftCubit>(
      create: (BuildContext context) => sl<EditShiftCubit>(),
    ),
    BlocProvider<ShiftListCubit>(
      create: (BuildContext context) => sl<ShiftListCubit>(),
    ),
    BlocProvider<SaveShiftListCubit>(
      create: (BuildContext context) => sl<SaveShiftListCubit>(),
    ),
    
  ];
}