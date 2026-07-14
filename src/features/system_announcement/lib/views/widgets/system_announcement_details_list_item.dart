import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/view_models/system_announcement_selection_cubit/system_announcement_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:date_time_converter/extensions/time_ago_extension.dart';

class SystemAnnouncementDetailsListItem extends StatelessWidget {
  const SystemAnnouncementDetailsListItem({
    super.key,
    required this.systemAnnouncement,
  });

  final SystemAnnouncementEntity systemAnnouncement;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<SystemAnnouncementSelectionCubit>()
          .selectSystemAnnouncement(
              systemAnnouncementEntity: systemAnnouncement),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      systemAnnouncement.title ?? 'Title',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      systemAnnouncement.announcementType?.name ??
                          'Announcement Type',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
