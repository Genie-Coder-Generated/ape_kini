import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:activity_log/view_models/edit_activity_log_cubit/edit_activity_log_cubit.dart';
import 'package:activity_log/view_models/activity_log_selection_cubit/activity_log_selection_cubit.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/views/widgets/activity_log_edit_form.dart';

class ActivityLogEditScreen extends StatelessWidget {
  const ActivityLogEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivityLogSelectionCubit, ActivityLogSelectionState>(
      builder: (context, state) {
        final ActivityLogEntity? activityLog = _getSelectedActivityLog(state);

        return WidgetInitializer<ActivityLogEntity?>(
          args: activityLog,
          onInit: (entity) =>
              context.read<EditActivityLogCubit>().initialize(entity),
          // ActivityLog Edit Form to Add or Update ActivityLog Info
          child: ActivityLogEditForm(activityLog: activityLog),
        );
      },
    );
  }

  ActivityLogEntity? _getSelectedActivityLog(ActivityLogSelectionState state) {
    return state is ActivityLogSelected ? state.activityLogEntity : null;
  }
}
