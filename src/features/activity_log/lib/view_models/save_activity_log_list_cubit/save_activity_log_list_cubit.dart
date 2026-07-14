import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:activity_log/activity_log.dart';
import 'package:activity_log/applications/managers/activity_log_data_manager.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/applications/data/models/activity_log_form_data.dart';

// ActivityLog save list item state
part 'save_activity_log_list_state.dart';

// Start ActivityLog Save List Item Cubit from here
class SaveActivityLogListCubit extends Cubit<SaveActivityLogListState> {
  SaveActivityLogListCubit({
    required this.activityLogDataManager,
  }) : super(SaveActivityLogListInitial());

  final ActivityLogDataManager activityLogDataManager;

  Future<void> saveActivityLogs(
      {required List<ActivityLogEntity> activityLogs}) async {
    emit(ActivityLogListSaving());

    for (var activityLogEntity in activityLogs) {
      emit(ActivityLogSaving());

      final ActivityLogFormData activityLogFormData = ActivityLogFormData(
        activityLogEntity: activityLogEntity,
      );

      activityLogDataManager.saveActivityLogInfo(
          activityLogFormData: activityLogFormData);
    }

    emit(ActivityLogListSaved());
  }
}
