import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:activity_log/constants/activity_log_router_path_const.dart';

// ActivityLog selection state class
part 'activity_log_selection_state.dart';

// Start ActivityLog Selection Cubit from here
class ActivityLogSelectionCubit extends Cubit<ActivityLogSelectionState>
    implements Disposable {
  ActivityLogSelectionCubit() : super(ActivityLogSelectInitial());

  void selectActivityLog({required ActivityLogEntity activityLogEntity}) {
    debugPrint(
        'SelectActivityLogCubit | selectActivityLog | ${activityLogEntity.toString()}');
    emit(ActivityLogSelected(activityLogEntity));
  }

  void unSelectActivityLog() => emit(ActivityLogUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
