import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/applications/data/models/notification_list_query.dart';
import 'package:notification/notification.dart';

// ----- Notification List Cubit state ------
part 'notification_list_state.dart';

// Notification List Cubit
class NotificationListCubit extends Cubit<NotificationListState> {
  NotificationListCubit({required this.getStreamAllNotifications})
      : super(NotificationListInitial());

  final GetStreamAllNotifications getStreamAllNotifications;

  // -------- Load Stream Notification List --------
  void loadAllNotifications() {
    debugPrint('NotificationCubit | loadAllNotifications | ');
    getStreamAllNotifications.loadStreamData(
      params: NotificationListQuery(),
      onLoading: () => emit(NotificationListLoading()),
      onEmpty: () => emit(NotificationListEmpty()),
      onSuccess: (notificationList) =>
          emit(NotificationListLoaded(notificationList: notificationList)),
      onFailed: (message) =>
          emit(NotificationListLoadingFailed(message: message)),
    );
  }
}
