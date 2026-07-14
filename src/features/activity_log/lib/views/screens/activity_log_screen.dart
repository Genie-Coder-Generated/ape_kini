import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:activity_log/views/widgets/create_activity_log_float_btn.dart';

import 'package:activity_log/views/widgets/activity_log_app_bar.dart';

import 'package:activity_log/views/widgets/activity_log_list_loader.dart';

class ActivityLogScreen extends StatelessWidget {
  const ActivityLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ActivityLogAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ActivityLogListLoader(),
      ),
      floatingActionButton: const CreateActivityLogFloatBtn(),
    );
  }
}
