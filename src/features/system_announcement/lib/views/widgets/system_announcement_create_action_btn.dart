import 'package:flutter/material.dart';
import 'package:system_announcement/views/widgets/system_announcement_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class SystemAnnouncementCreateActionBtn extends StatelessWidget {
  const SystemAnnouncementCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake SystemAnnouncement List',
          child: const SystemAnnouncementListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
