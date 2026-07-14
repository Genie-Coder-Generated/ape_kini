import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notification/notification.dart';
import 'package:notification/applications/data/models/notification_delete_data.dart';
import 'package:notification/applications/managers/notification_data_manager.dart';
import 'package:notification/applications/data/builders/i_builder/i_notification_data_builder.dart';
import 'package:notification/applications/managers/notification_form_manager.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:notification/applications/managers/notification_image_state_manager.dart';

part 'notification_delete_state.dart';

class NotificationDeleteCubit extends Cubit<NotificationDeleteState> {
  NotificationDeleteCubit({
    required this.notificationFormManager,
    required this.notificationDataBuilder,
    required this.notificationDataManager,
    required this.notificationImageStateManager,
  }) : super(const NotificationDeleteState());

  final NotificationFormManager notificationFormManager;
  final NotificationDataManager notificationDataManager;
  final INotificationDataBuilder notificationDataBuilder;

  final NotificationImageStateManager notificationImageStateManager;

  ImageFieldCubit get imgUrlFieldCubit => notificationFormManager.imgUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteNotificationFromForm({
    required String notificationId,
  }) async {
    await deleteNotification(
      notificationId: notificationId,
      imgUrl: imgUrlFieldCubit.state.imageUrl,
      imgUrlCubit: imgUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteNotificationByEntity({
    required NotificationEntity notificationEntity,
  }) async {
    await deleteNotification(
      notificationId: notificationEntity.id,
      imgUrl: notificationEntity.imgUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteNotification({
    required String? notificationId,
    String? imgUrl,
    ImageFieldCubit? imgUrlCubit,
  }) async {
    final NotificationDeleteData? deleteData = _buildNotificationDeleteData(
      notificationId: notificationId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase Notification document data
        notificationDataManager.deleteNotificationInfo(
          notificationDeleteData: deleteData,
        ),

        // 2. Clean up Notification Images

        notificationImageStateManager.deleteImage(
          imgUrl: imgUrl,
          cubit: imgUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('NotificationDeleteCubit | deleteNotification | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  NotificationDeleteData? _buildNotificationDeleteData({
    required String? notificationId,
  }) {
    return notificationDataBuilder.buildDeleteData(
      notificationId: notificationId,
    );
  }
}
