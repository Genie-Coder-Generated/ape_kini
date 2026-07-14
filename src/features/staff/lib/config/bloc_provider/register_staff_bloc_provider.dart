import 'package:staff/view_models/staff_list_cubit/staff_list_cubit.dart';
import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';
import 'package:staff/view_models/edit_staff_cubit/edit_staff_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/staff.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:staff/view_models/save_staff_list_cubit/save_staff_list_cubit.dart';


import 'package:staff/view_models/staff_search_cubit/staff_search_cubit.dart';


abstract final class StaffBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Staff Bloc Provider ------
    BlocProvider<StaffSelectionCubit>.value(
      value: sl<StaffSelectionCubit>(),
    ),
    BlocProvider<EditStaffCubit>(
      create: (BuildContext context) => sl<EditStaffCubit>(),
    ),
    BlocProvider<StaffListCubit>(
      create: (BuildContext context) => sl<StaffListCubit>(),
    ),
    BlocProvider<SaveStaffListCubit>(
      create: (BuildContext context) => sl<SaveStaffListCubit>(),
    ),
    
    BlocProvider<StaffSearchCubit>(
      create: (BuildContext context) => sl<StaffSearchCubit>(),
    ),
    
  ];
}