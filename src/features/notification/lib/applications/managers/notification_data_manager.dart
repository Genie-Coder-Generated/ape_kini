import 'package:notification/applications/data/models/notification_delete_data.dart';
import 'package:notification/applications/data/models/notification_form_data.dart';
import 'package:notification/constants/notification_txt_const.dart';
import 'package:notification/domain/usecases/delete_notification.dart';
import 'package:notification/domain/usecases/save_notification.dart';
import 'package:notification/domain/usecases/update_notification.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class NotificationDataManager {
  final SaveNotification saveNotification;
  final UpdateNotification updateNotification;
  final DeleteNotification deleteNotification;

  NotificationDataManager({
    required this.saveNotification,
    required this.updateNotification,
    required this.deleteNotification,
  });

  Future<String?> saveNotificationInfo({
    required NotificationFormData notificationFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveNotification(
      notificationFormData,
    );

    return eitherResponse.handleReport(
      successMsg: NotificationTxtConst.notificationSavedSuccessfully,
    );
  }

  Future<void> updateNotificationInfo({
    required NotificationFormData notificationFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateNotification(
      notificationFormData,
    );

    eitherResponse.handleReport(
      successMsg: NotificationTxtConst.notificationUpdatedSuccessfully,
    );
  }

  Future<void> deleteNotificationInfo({
    required NotificationDeleteData notificationDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteNotification(
      notificationDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: NotificationTxtConst.notificationDeletedSuccessfully,
    );
  }
}
