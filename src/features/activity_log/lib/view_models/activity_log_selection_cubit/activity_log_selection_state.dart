part of 'activity_log_selection_cubit.dart';

abstract class ActivityLogSelectionState extends Equatable {
  const ActivityLogSelectionState();
}

class ActivityLogSelectInitial extends ActivityLogSelectionState {
  @override
  List<Object> get props => [];
}

class ActivityLogSelected extends ActivityLogSelectionState {
  final ActivityLogEntity activityLogEntity;

  const ActivityLogSelected(this.activityLogEntity);

  @override
  List<Object> get props => [activityLogEntity];
}

class ActivityLogUnSelect extends ActivityLogSelectionState {
  @override
  List<Object> get props => [];
}
