import 'package:notification/view_models/notification_list_cubit/notification_list_cubit.dart';
import 'package:notification/view_models/notification_selection_cubit/notification_selection_cubit.dart';
import 'package:notification/view_models/edit_notification_cubit/edit_notification_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notification/notification.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:notification/view_models/save_notification_list_cubit/save_notification_list_cubit.dart';



abstract final class NotificationBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Notification Bloc Provider ------
    BlocProvider<NotificationSelectionCubit>.value(
      value: sl<NotificationSelectionCubit>(),
    ),
    BlocProvider<EditNotificationCubit>(
      create: (BuildContext context) => sl<EditNotificationCubit>(),
    ),
    BlocProvider<NotificationListCubit>(
      create: (BuildContext context) => sl<NotificationListCubit>(),
    ),
    BlocProvider<SaveNotificationListCubit>(
      create: (BuildContext context) => sl<SaveNotificationListCubit>(),
    ),
    
  ];
}