import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:notification/views/widgets/create_notification_float_btn.dart';

import 'package:notification/views/widgets/notification_app_bar.dart';

import 'package:notification/views/widgets/notification_list_loader.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NotificationAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const NotificationListLoader(),
      ),
      floatingActionButton: const CreateNotificationFloatBtn(),
    );
  }
}
