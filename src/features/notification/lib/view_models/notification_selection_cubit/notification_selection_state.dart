part of 'notification_selection_cubit.dart';

abstract class NotificationSelectionState extends Equatable {
  const NotificationSelectionState();
}

class NotificationSelectInitial extends NotificationSelectionState {
  @override
  List<Object> get props => [];
}

class NotificationSelected extends NotificationSelectionState {
  final NotificationEntity notificationEntity;

  const NotificationSelected(this.notificationEntity);

  @override
  List<Object> get props => [notificationEntity];
}

class NotificationUnSelect extends NotificationSelectionState {
  @override
  List<Object> get props => [];
}
