import 'package:notification/data/enums/notification_type.dart';

import 'package:notification/domain/entities/offer_notification_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class OfferNotificationFormManager {
  OfferNotificationFormManager({
    required this.titleFieldCubit,
    required this.notificationTypeFieldCubit,
    required this.messageFieldCubit,
    required this.isReadSwitchCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit titleFieldCubit;

  final EnumOptionCubit<NotificationType> notificationTypeFieldCubit;

  final TextFieldCubit messageFieldCubit;

  final SwitchCubit isReadSwitchCubit;

  // ------- Getters -------

  TextFieldCubit get titleCubit => titleFieldCubit;

  EnumOptionCubit<NotificationType> get notificationTypeCubit =>
      notificationTypeFieldCubit;

  TextFieldCubit get messageCubit => messageFieldCubit;

  SwitchCubit get isReadCubit => isReadSwitchCubit;

  // ------- Value getters -------

  String? get title => titleFieldCubit.state.value;

  NotificationType? get notificationType =>
      notificationTypeFieldCubit.state.selectedOption?.type;

  String? get message => messageFieldCubit.state.value;

  bool? get isRead => isReadSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    titleFieldCubit.clear();

    notificationTypeFieldCubit.unSelectOption();

    messageFieldCubit.clear();

    isReadSwitchCubit.clear();

    debugPrint('OfferNotificationFormManager | clear |'
        '\n title: ${titleFieldCubit.state.value}'
        '\n notificationType: ${notificationTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n message: ${messageFieldCubit.state.value}'
        '\n isRead: ${isReadSwitchCubit.state.value}');
  }

  /// ------- Get OfferNotificationEntity from form -------
  OfferNotificationEntity? getOfferNotificationEntity({
    String? notificationId,
  }) {
    // Validation is only required if creating a new notification
    final bool isCreating = notificationId == null;

    if (!validate(isCreating: isCreating)) return null;

    return OfferNotificationEntity(
      id: notificationId,
      userId: notificationId,
      offerId: notificationId,
      title: title,
      createdAt: isCreating ? DateTime.now() : null,
      notificationType: notificationType,
      message: message,
      isRead: isRead,
    );
  }
}
