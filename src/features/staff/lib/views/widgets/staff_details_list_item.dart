import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class StaffDetailsListItem extends StatelessWidget {
  const StaffDetailsListItem({
    super.key,
    required this.staff,
  });

  final StaffEntity staff;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          context.read<StaffSelectionCubit>().selectStaff(staffEntity: staff),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              AppCircleAvatar(imageSource: staff.imgUrl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      staff.name ?? 'Name',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      staff.phone ?? 'Phone',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                staff.updatedAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
