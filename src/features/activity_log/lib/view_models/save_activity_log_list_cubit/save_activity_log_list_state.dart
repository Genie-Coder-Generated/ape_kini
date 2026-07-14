part of 'save_activity_log_list_cubit.dart';

abstract class SaveActivityLogListState extends Equatable {
  const SaveActivityLogListState();
}

class SaveActivityLogListInitial extends SaveActivityLogListState {
  @override
  List<Object> get props => [];
}

class ActivityLogSaving extends SaveActivityLogListState {
  @override
  List<Object?> get props => [];
}

class ActivityLogSaved extends SaveActivityLogListState {
  final String? activityLogId;

  const ActivityLogSaved({this.activityLogId});
  @override
  List<Object?> get props => [activityLogId];
}

class ActivityLogListSaving extends SaveActivityLogListState {
  @override
  List<Object?> get props => [];
}

class ActivityLogListSaved extends SaveActivityLogListState {
  @override
  List<Object?> get props => [];
}

class ActivityLogSavingFailed extends SaveActivityLogListState {
  final String message;

  const ActivityLogSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ActivityLogSubmissionFailed extends SaveActivityLogListState {
  final String message;

  const ActivityLogSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
