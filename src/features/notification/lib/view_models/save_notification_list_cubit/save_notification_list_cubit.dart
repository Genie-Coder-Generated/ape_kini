import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:notification/notification.dart';
import 'package:notification/applications/managers/notification_data_manager.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/applications/data/models/notification_form_data.dart';

// Notification save list item state
part 'save_notification_list_state.dart';

// Start Notification Save List Item Cubit from here
class SaveNotificationListCubit extends Cubit<SaveNotificationListState> {
  SaveNotificationListCubit({
    required this.notificationDataManager,
  }) : super(SaveNotificationListInitial());

  final NotificationDataManager notificationDataManager;

  Future<void> saveNotifications(
      {required List<NotificationEntity> notifications}) async {
    emit(NotificationListSaving());

    for (var notificationEntity in notifications) {
      emit(NotificationSaving());

      final NotificationFormData notificationFormData = NotificationFormData(
        notificationEntity: notificationEntity,
      );

      notificationDataManager.saveNotificationInfo(
          notificationFormData: notificationFormData);
    }

    emit(NotificationListSaved());
  }
}
