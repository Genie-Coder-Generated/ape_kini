part of 'activity_log_list_cubit.dart';

abstract class ActivityLogListState extends Equatable {
  const ActivityLogListState();
}

class ActivityLogListInitial extends ActivityLogListState {
  @override
  List<Object> get props => [];
}

class ActivityLogListLoading extends ActivityLogListState {
  @override
  List<Object?> get props => [];
}

class ActivityLogListEmpty extends ActivityLogListState {
  @override
  List<Object> get props => [];
}

class ActivityLogListLoaded extends ActivityLogListState {
  final List<ActivityLogEntity> activityLogList;

  const ActivityLogListLoaded({required this.activityLogList});

  @override
  List<Object> get props => [activityLogList];
}

class ActivityLogListLoadingFailed extends ActivityLogListState {
  final String message;

  const ActivityLogListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
