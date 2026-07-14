part of 'save_notification_list_cubit.dart';

abstract class SaveNotificationListState extends Equatable {
  const SaveNotificationListState();
}

class SaveNotificationListInitial extends SaveNotificationListState {
  @override
  List<Object> get props => [];
}

class NotificationSaving extends SaveNotificationListState {
  @override
  List<Object?> get props => [];
}

class NotificationSaved extends SaveNotificationListState {
  final String? notificationId;

  const NotificationSaved({this.notificationId});
  @override
  List<Object?> get props => [notificationId];
}

class NotificationListSaving extends SaveNotificationListState {
  @override
  List<Object?> get props => [];
}

class NotificationListSaved extends SaveNotificationListState {
  @override
  List<Object?> get props => [];
}

class NotificationSavingFailed extends SaveNotificationListState {
  final String message;

  const NotificationSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class NotificationSubmissionFailed extends SaveNotificationListState {
  final String message;

  const NotificationSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
