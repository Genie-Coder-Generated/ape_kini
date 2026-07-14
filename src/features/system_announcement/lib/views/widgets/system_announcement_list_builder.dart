import 'package:flutter/material.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:system_announcement/views/widgets/system_announcement_list_item.dart';

class SystemAnnouncementListBuilder extends StatelessWidget {
  const SystemAnnouncementListBuilder(
      {super.key, required this.systemAnnouncements});

  final List<SystemAnnouncementEntity> systemAnnouncements;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<SystemAnnouncementEntity>(
      listData: systemAnnouncements,
      child: (SystemAnnouncementEntity systemAnnouncement) =>
          SystemAnnouncementListItem(systemAnnouncement: systemAnnouncement),
    );
  }
}
