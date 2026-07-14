part of 'notification_list_cubit.dart';

abstract class NotificationListState extends Equatable {
  const NotificationListState();
}

class NotificationListInitial extends NotificationListState {
  @override
  List<Object> get props => [];
}

class NotificationListLoading extends NotificationListState {
  @override
  List<Object?> get props => [];
}

class NotificationListEmpty extends NotificationListState {
  @override
  List<Object> get props => [];
}

class NotificationListLoaded extends NotificationListState {
  final List<NotificationEntity> notificationList;

  const NotificationListLoaded({required this.notificationList});

  @override
  List<Object> get props => [notificationList];
}

class NotificationListLoadingFailed extends NotificationListState {
  final String message;

  const NotificationListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
