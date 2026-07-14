import 'package:notification/data/enums/notification_type.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:notification/applications/data/builders/i_builder/i_notification_data_builder.dart';
import 'package:notification/applications/data/models/notification_form_data.dart';
import 'package:notification/applications/managers/notification_data_manager.dart';
import 'package:notification/applications/managers/notification_form_manager.dart';

import 'package:notification/applications/managers/notification_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:notification/notification.dart';

part 'edit_notification_state.dart';

class EditNotificationCubit extends Cubit<EditNotificationState> {
  EditNotificationCubit({
    required this.notificationFormManager,
    required this.notificationDataManager,
    required this.notificationDataBuilder,
    required this.notificationImageStateManager,
  }) : super(const EditNotificationState());

  // ------- Field declarations -------
  final NotificationFormManager notificationFormManager;
  final NotificationDataManager notificationDataManager;
  final INotificationDataBuilder notificationDataBuilder;

  final NotificationImageStateManager notificationImageStateManager;

  ImageFieldCubit get imgUrlFieldCubit => notificationFormManager.imgUrlCubit;

  TextFieldCubit get titleFieldCubit => notificationFormManager.titleCubit;

  TextFieldCubit get messageFieldCubit => notificationFormManager.messageCubit;

  SwitchCubit get isReadSwitchCubit => notificationFormManager.isReadCubit;

  TextFieldCubit get shopIdFieldCubit =>
      notificationFormManager.shopManager.idCubit;

  TextFieldCubit get shopNameFieldCubit =>
      notificationFormManager.shopManager.nameCubit;

  TextFieldCubit get shopImgUrlFieldCubit =>
      notificationFormManager.shopManager.imgUrlCubit;

  EnumOptionCubit<NotificationType> get notificationTypeNameFieldCubit =>
      notificationFormManager.notificationTypeManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    notificationFormManager.clear();
    emit(const EditNotificationState());
  }

  void initialize(NotificationEntity? notification) {
    final bool isUpdate = notification?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        notificationId: notification?.id,
      ),
    );

    if (!isUpdate || notification == null) return;

    titleFieldCubit.onChanged(notification.title);

    messageFieldCubit.onChanged(notification.message);

    isReadSwitchCubit.toggle(value: notification.isRead);

    shopIdFieldCubit.onChanged(notification.shop?.id);

    shopNameFieldCubit.onChanged(notification.shop?.name);

    shopImgUrlFieldCubit.onChanged(notification.shop?.imgUrl);
  }

  // -------- Submit Notification Edit Form -------------
  void submitNotificationForm({String? notificationId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        notificationFormManager.validate(isCreating: notificationId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Notification Form validation failed')));
      return;
    }

    submit(notificationId: notificationId);
  }

  // ----- Save / Update the Notification Entity -------
  Future<void> submit({String? notificationId}) async {
    final NotificationFormData? notificationFormData =
        _buildNotificationFormData(notificationId: notificationId);

    if (notificationFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid Notification Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (notificationId == null) {
        notificationId = await notificationDataManager.saveNotificationInfo(
            notificationFormData: notificationFormData);
      } else {
        await notificationDataManager.updateNotificationInfo(
            notificationFormData: notificationFormData);
      }

      await notificationImageStateManager.uploadImage(
        notificationId: notificationId,
        pickedFile: notificationFormManager.imgUrlPickedFile,
        cubit: imgUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  NotificationFormData? _buildNotificationFormData({String? notificationId}) {
    final NotificationEntity? notificationEntity =
        notificationFormManager.getNotificationEntity(
      notificationId: notificationId ?? state.notificationId,
    );

    return notificationDataBuilder.buildFormData(
      notificationEntity: notificationEntity,
    );
  }
}
