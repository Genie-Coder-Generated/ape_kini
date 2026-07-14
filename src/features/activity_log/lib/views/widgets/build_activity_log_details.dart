import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/view_models/activity_log_selection_cubit/activity_log_selection_cubit.dart';
import 'package:activity_log/view_models/edit_activity_log_cubit/edit_activity_log_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:activity_log/constants/activity_log_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildActivityLogDetails extends StatelessWidget {
  const BuildActivityLogDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivityLogSelectionCubit, ActivityLogSelectionState>(
      builder: (context, state) {
        if (state is ActivityLogSelected) {
          final ActivityLogEntity activityLog = state.activityLogEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- ActivityLog Action Info -------
              Text(activityLog.action ?? 'No action Available',
                  style: AppTextStyles.titleLarge),

              // ----- ActivityLog EntityType Info -------
              Text(activityLog.entityType ?? 'No entityType Available',
                  style: AppTextStyles.titleLarge),

              // ----- ActivityLog IpAddress Info -------
              Text(activityLog.ipAddress ?? 'No ipAddress Available',
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No activityLog selected.');
        }
      },
    );
  }
}
