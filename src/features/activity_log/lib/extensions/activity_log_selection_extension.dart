import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/view_models/activity_log_selection_cubit/activity_log_selection_cubit.dart';

extension ActivityLogSelectionExtension on ActivityLogSelectionCubit {
  ActivityLogEntity? get selectedActivityLog {
    final state = this.state;
    return state is ActivityLogSelected ? state.activityLogEntity : null;
  }
}
