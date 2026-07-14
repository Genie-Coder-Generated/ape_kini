import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/view_models/activity_log_list_cubit/activity_log_list_cubit.dart';
import 'package:activity_log/views/widgets/activity_log_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ActivityLogDetailsListLoader extends StatelessWidget {
  const ActivityLogDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivityLogListCubit, ActivityLogListState>(
        bloc: context.read<ActivityLogListCubit>()..loadAllActivityLogs(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is ActivityLogListLoaded) {
            final List<ActivityLogEntity> activityLogs = state.activityLogList;
            debugPrint(
                'ActivityLogList | activityLogs length: ${activityLogs.length}');

            return ActivityLogDetailsListBuilder(activityLogs: activityLogs);
          } else if (state is ActivityLogListLoading) {
            return const BuildLoading();
          } else if (state is ActivityLogListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No ActivityLog Available.');
          }
        });
  }
}
