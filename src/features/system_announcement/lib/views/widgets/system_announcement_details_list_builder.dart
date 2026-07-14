import 'package:flutter/material.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/views/widgets/system_announcement_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class SystemAnnouncementDetailsListBuilder extends StatelessWidget {
  const SystemAnnouncementDetailsListBuilder(
      {super.key, required this.systemAnnouncements});

  final List<SystemAnnouncementEntity> systemAnnouncements;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<
        SystemAnnouncementEntity>(
      child: Column(
        children: systemAnnouncements
            .map((SystemAnnouncementEntity systemAnnouncement) =>
                SystemAnnouncementDetailsListItem(
                    systemAnnouncement: systemAnnouncement))
            .toList(),
      ),
    );
  }
}
