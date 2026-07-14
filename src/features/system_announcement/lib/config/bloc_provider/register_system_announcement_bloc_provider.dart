import 'package:system_announcement/view_models/system_announcement_list_cubit/system_announcement_list_cubit.dart';
import 'package:system_announcement/view_models/system_announcement_selection_cubit/system_announcement_selection_cubit.dart';
import 'package:system_announcement/view_models/edit_system_announcement_cubit/edit_system_announcement_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:system_announcement/system_announcement.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:system_announcement/view_models/save_system_announcement_list_cubit/save_system_announcement_list_cubit.dart';



abstract final class SystemAnnouncementBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- SystemAnnouncement Bloc Provider ------
    BlocProvider<SystemAnnouncementSelectionCubit>.value(
      value: sl<SystemAnnouncementSelectionCubit>(),
    ),
    BlocProvider<EditSystemAnnouncementCubit>(
      create: (BuildContext context) => sl<EditSystemAnnouncementCubit>(),
    ),
    BlocProvider<SystemAnnouncementListCubit>(
      create: (BuildContext context) => sl<SystemAnnouncementListCubit>(),
    ),
    BlocProvider<SaveSystemAnnouncementListCubit>(
      create: (BuildContext context) => sl<SaveSystemAnnouncementListCubit>(),
    ),
    
  ];
}