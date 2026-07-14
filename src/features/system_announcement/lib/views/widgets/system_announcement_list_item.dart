import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/view_models/system_announcement_selection_cubit/system_announcement_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:date_time_converter/extensions/time_ago_extension.dart';

class SystemAnnouncementListItem extends StatelessWidget {
  const SystemAnnouncementListItem({
    super.key,
    required this.systemAnnouncement,
  });

  final SystemAnnouncementEntity systemAnnouncement;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<SystemAnnouncementSelectionCubit>()
              .selectSystemAnnouncement(
                  systemAnnouncementEntity: systemAnnouncement),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            systemAnnouncement.title ?? 'Title',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            systemAnnouncement.announcementType?.name ?? 'Announcement Type',
            style: AppTextStyles.subtitle,
          ),
        ),
      ),
    );
  }
}
