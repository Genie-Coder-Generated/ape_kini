import 'package:flutter/material.dart';
import 'package:activity_log/constants/activity_log_txt_const.dart';
import 'activity_log_text_field.dart';
import 'activity_log_form_submit_button.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/view_models/edit_activity_log_cubit/edit_activity_log_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class ActivityLogEditForm extends StatelessWidget {
  const ActivityLogEditForm({super.key, this.activityLog});

  final ActivityLogEntity? activityLog;

  @override
  Widget build(BuildContext context) {
    final editActivityLogCubit = context.read<EditActivityLogCubit>();
    final formKey = editActivityLogCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditActivityLogCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editActivityLogCubit.state.isUpdate || activityLog?.id != null
                  ? ActivityLogTxtConst.updateActivityLog
                  : ActivityLogTxtConst.newActivityLog,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- ActivityLog Action input Field -------
            ActivityLogTextField(
              labelText: ActivityLogTxtConst.activityLogAction,
              hintText: ActivityLogTxtConst.enterActivityLogAction,
              fieldCubit: editActivityLogCubit.actionFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- ActivityLog Entity Type input Field -------
            ActivityLogTextField(
              labelText: ActivityLogTxtConst.activityLogEntityType,
              hintText: ActivityLogTxtConst.enterActivityLogEntityType,
              fieldCubit: editActivityLogCubit.entityTypeFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- ActivityLog Ip Address input Field -------
            ActivityLogTextField(
              labelText: ActivityLogTxtConst.activityLogIpAddress,
              hintText: ActivityLogTxtConst.enterActivityLogIpAddress,
              fieldCubit: editActivityLogCubit.ipAddressFieldCubit,
            ),

            // ----- ActivityLog Admin ID input Field -------
            ActivityLogTextField(
              labelText: ActivityLogTxtConst.activityLogAdminId,
              hintText: ActivityLogTxtConst.enterActivityLogAdminId,
              fieldCubit: editActivityLogCubit.adminIdFieldCubit,
            ),

            // ----- ActivityLog Admin Name input Field -------
            ActivityLogTextField(
              labelText: ActivityLogTxtConst.activityLogAdminName,
              hintText: ActivityLogTxtConst.enterActivityLogAdminName,
              fieldCubit: editActivityLogCubit.adminNameFieldCubit,
            ),

            // ----- ActivityLog Admin Img Url input Field -------
            ActivityLogTextField(
              labelText: ActivityLogTxtConst.activityLogAdminImgUrl,
              hintText: ActivityLogTxtConst.enterActivityLogAdminImgUrl,
              fieldCubit: editActivityLogCubit.adminImgUrlFieldCubit,
            ),

            // ----- ActivityLog Changes input Field -------
            ActivityLogTextField(
              labelText: ActivityLogTxtConst.activityLogChanges,
              hintText: ActivityLogTxtConst.enterActivityLogChanges,
              fieldCubit: editActivityLogCubit.changesFieldCubit,
            ),

            const SizedBox(height: 8),

            ActivityLogFormSubmitButton(activityLogId: activityLog?.id),
          ],
        ),
      ),
    );
  }
}
