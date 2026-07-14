import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/applications/data/models/activity_log_list_query.dart';
import 'package:activity_log/activity_log.dart';

// ----- ActivityLog List Cubit state ------
part 'activity_log_list_state.dart';

// ActivityLog List Cubit
class ActivityLogListCubit extends Cubit<ActivityLogListState> {
  ActivityLogListCubit({required this.getStreamAllActivityLogs})
      : super(ActivityLogListInitial());

  final GetStreamAllActivityLogs getStreamAllActivityLogs;

  // -------- Load Stream ActivityLog List --------
  void loadAllActivityLogs() {
    debugPrint('ActivityLogCubit | loadAllActivityLogs | ');
    getStreamAllActivityLogs.loadStreamData(
      params: ActivityLogListQuery(),
      onLoading: () => emit(ActivityLogListLoading()),
      onEmpty: () => emit(ActivityLogListEmpty()),
      onSuccess: (activityLogList) =>
          emit(ActivityLogListLoaded(activityLogList: activityLogList)),
      onFailed: (message) =>
          emit(ActivityLogListLoadingFailed(message: message)),
    );
  }
}
