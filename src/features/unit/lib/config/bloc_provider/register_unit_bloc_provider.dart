import 'package:unit/view_models/unit_list_cubit/unit_list_cubit.dart';
import 'package:unit/view_models/unit_selection_cubit/unit_selection_cubit.dart';
import 'package:unit/view_models/edit_unit_cubit/edit_unit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unit/unit.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:unit/view_models/save_unit_list_cubit/save_unit_list_cubit.dart';



abstract final class UnitBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Unit Bloc Provider ------
    BlocProvider<UnitSelectionCubit>.value(
      value: sl<UnitSelectionCubit>(),
    ),
    BlocProvider<EditUnitCubit>(
      create: (BuildContext context) => sl<EditUnitCubit>(),
    ),
    BlocProvider<UnitListCubit>(
      create: (BuildContext context) => sl<UnitListCubit>(),
    ),
    BlocProvider<SaveUnitListCubit>(
      create: (BuildContext context) => sl<SaveUnitListCubit>(),
    ),
    
  ];
}