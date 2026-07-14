import 'package:activity_log/view_models/activity_log_list_cubit/activity_log_list_cubit.dart';
import 'package:activity_log/view_models/activity_log_selection_cubit/activity_log_selection_cubit.dart';
import 'package:activity_log/view_models/edit_activity_log_cubit/edit_activity_log_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:activity_log/activity_log.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:activity_log/view_models/save_activity_log_list_cubit/save_activity_log_list_cubit.dart';



abstract final class ActivityLogBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- ActivityLog Bloc Provider ------
    BlocProvider<ActivityLogSelectionCubit>.value(
      value: sl<ActivityLogSelectionCubit>(),
    ),
    BlocProvider<EditActivityLogCubit>(
      create: (BuildContext context) => sl<EditActivityLogCubit>(),
    ),
    BlocProvider<ActivityLogListCubit>(
      create: (BuildContext context) => sl<ActivityLogListCubit>(),
    ),
    BlocProvider<SaveActivityLogListCubit>(
      create: (BuildContext context) => sl<SaveActivityLogListCubit>(),
    ),
    
  ];
}