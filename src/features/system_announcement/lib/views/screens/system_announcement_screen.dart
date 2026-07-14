import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:system_announcement/views/widgets/create_system_announcement_float_btn.dart';

import 'package:system_announcement/views/widgets/system_announcement_app_bar.dart';

import 'package:system_announcement/views/widgets/system_announcement_list_loader.dart';

class SystemAnnouncementScreen extends StatelessWidget {
  const SystemAnnouncementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SystemAnnouncementAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const SystemAnnouncementListLoader(),
      ),
      floatingActionButton: const CreateSystemAnnouncementFloatBtn(),
    );
  }
}
