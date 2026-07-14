import 'package:notification/data/enums/notification_type.dart';

import 'package:notification/domain/entities/notification_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:cross_file/cross_file.dart';

class NotificationFormManager {
  NotificationFormManager({
    required this.imgUrlFieldCubit,
    required this.titleFieldCubit,
    required this.messageFieldCubit,
    required this.isReadSwitchCubit,
    required this.notificationTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imgUrlFieldCubit;

  final TextFieldCubit titleFieldCubit;

  final TextFieldCubit messageFieldCubit;

  final SwitchCubit isReadSwitchCubit;

  final EnumOptionCubit<NotificationType> notificationTypeFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get imgUrlCubit => imgUrlFieldCubit;

  TextFieldCubit get titleCubit => titleFieldCubit;

  TextFieldCubit get messageCubit => messageFieldCubit;

  SwitchCubit get isReadCubit => isReadSwitchCubit;

  EnumOptionCubit<NotificationType> get notificationTypeCubit =>
      notificationTypeFieldCubit;

  // ------- Value getters -------

  String? get imgUrl => imgUrlFieldCubit.state.imageUrl;
  XFile? get imgUrlPickedFile => imgUrlFieldCubit.state.pickedFile;

  String? get title => titleFieldCubit.state.value;

  String? get message => messageFieldCubit.state.value;

  bool? get isRead => isReadSwitchCubit.state.value;

  NotificationType? get notificationType =>
      notificationTypeFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imgUrlFieldCubit.clear();

    titleFieldCubit.clear();

    messageFieldCubit.clear();

    isReadSwitchCubit.clear();

    notificationTypeFieldCubit.unSelectOption();

    debugPrint('NotificationFormManager | clear |'
        '\n imgUrlPickedFile: ${imgUrlFieldCubit.state.pickedFile?.path}'
        '\n title: ${titleFieldCubit.state.value}'
        '\n message: ${messageFieldCubit.state.value}'
        '\n isRead: ${isReadSwitchCubit.state.value}'
        '\n notificationType: ${notificationTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get NotificationEntity from form -------
  NotificationEntity? getNotificationEntity({
    String? notificationId,
  }) {
    // Validation is only required if creating a new notification
    final bool isCreating = notificationId == null;

    if (!validate(isCreating: isCreating)) return null;

    return NotificationEntity(
      id: notificationId,
      imgUrl: imgUrl,
      title: title,
      message: message,
      createdAt: isCreating ? DateTime.now() : null,
      notificationType: notificationType,
    );
  }
}
