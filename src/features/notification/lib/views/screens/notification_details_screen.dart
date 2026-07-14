import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:notification/views/widgets/create_notification_float_btn.dart';

import 'package:notification/views/widgets/notification_details_app_bar.dart';

import 'package:notification/views/widgets/build_notification_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notification/view_models/notification_selection_cubit/notification_selection_cubit.dart';

class NotificationDetailsScreen extends StatelessWidget {
  const NotificationDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<NotificationSelectionCubit>().unSelectNotification(),
      child: Scaffold(
        appBar: const NotificationDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildNotificationDetails(),
        ),
        floatingActionButton: const CreateNotificationFloatBtn(),
      ),
    );
  }
}
