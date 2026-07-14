import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

// Notification selection state class
part 'notification_selection_state.dart';

// Start Notification Selection Cubit from here
class NotificationSelectionCubit extends Cubit<NotificationSelectionState>
    implements Disposable {
  NotificationSelectionCubit() : super(NotificationSelectInitial());

  void selectNotification({required NotificationEntity notificationEntity}) {
    debugPrint(
        'SelectNotificationCubit | selectNotification | ${notificationEntity.toString()}');
    emit(NotificationSelected(notificationEntity));
  }

  void unSelectNotification() => emit(NotificationUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
