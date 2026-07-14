import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:notification/constants/notification_fire_store_path_const.dart';
import 'i_data_sources/i_notification_service_fire_store_data_source.dart';

import '../../../domain/entities/notification_entity.dart';
import '../../models/notification_model.dart';

class NotificationServiceFireStoreDataSourceImpl
    implements INotificationServiceFireStoreDataSource {
  NotificationServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveNotification({
    required NotificationModel notification,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          NotificationFireStorePathConst.notificationCollection(
        userId: userId,
      );

      final String? notificationId = await iFireStoreDbCrudService.saveDocument(
        data: notification.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Notification Saved Successfully',
      );
      debugPrint(
          'NotificationServiceFireStoreDataSourceImpl | saveNotification | notificationId: $notificationId');

      if (notificationId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: NotificationModel(id: notificationId).toJson(),
          collectionPath: collectionPath,
          id: notificationId,
        );
        return notificationId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'NotificationServiceFireStoreDataSourceImpl | saveNotification | Error saving Notification: $e');
      return null;
    }
  }

  @override
  Future<bool> updateNotification({
    required NotificationModel notification,
    required String userId,
  }) async {
    try {
      final String? notificationId = notification.id;

      if (notificationId != null) {
        final String collectionPath =
            NotificationFireStorePathConst.notificationCollection(
          userId: userId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: notification.toJson(),
          collectionPath: collectionPath,
          id: notificationId,
          successTxt: 'Notification updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'NotificationServiceFireStoreDataSourceImpl | updateNotification | Error updating Notification: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteNotification({
    required String notificationId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          NotificationFireStorePathConst.notificationCollection(
        userId: userId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: notificationId,
        successTxt: 'Notification deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'NotificationServiceFireStoreDataSourceImpl | deleteNotification | Error deleting Notification: $e');
      return false;
    }
  }

  @override
  Future<NotificationEntity?> getNotification({
    required String notificationId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          NotificationFireStorePathConst.notificationById(
        notificationId: notificationId,
        userId: userId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: notificationId);

      return json != null ? NotificationModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'NotificationServiceFireStoreDataSourceImpl | getNotification | error: $e');
      return null;
    }
  }

  @override
  Stream<List<NotificationEntity>>? getStreamAllNotifications({
    required String userId,
  }) {
    try {
      final String collectionPath =
          NotificationFireStorePathConst.notificationCollection(
        userId: userId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => NotificationModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'NotificationServiceFireStoreDataSourceImpl | getStreamAllNotifications | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
