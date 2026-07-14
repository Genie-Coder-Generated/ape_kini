import 'package:admin/view_models/admin_list_cubit/admin_list_cubit.dart';
import 'package:admin/view_models/admin_selection_cubit/admin_selection_cubit.dart';
import 'package:admin/view_models/edit_admin_cubit/edit_admin_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:admin/admin.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:admin/view_models/save_admin_list_cubit/save_admin_list_cubit.dart';



abstract final class AdminBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Admin Bloc Provider ------
    BlocProvider<AdminSelectionCubit>.value(
      value: sl<AdminSelectionCubit>(),
    ),
    BlocProvider<EditAdminCubit>(
      create: (BuildContext context) => sl<EditAdminCubit>(),
    ),
    BlocProvider<AdminListCubit>(
      create: (BuildContext context) => sl<AdminListCubit>(),
    ),
    BlocProvider<SaveAdminListCubit>(
      create: (BuildContext context) => sl<SaveAdminListCubit>(),
    ),
    
  ];
}