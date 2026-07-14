import 'package:message/data/enums/message_type.dart';

import 'package:message/data/enums/message_delivery_status.dart';

import 'package:message/domain/entities/message_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:message/domain/entities/message_reaction_entity.dart';

import 'package:message/domain/entities/media_payload_entity.dart';

class MessageFormManager {
  MessageFormManager({
    required this.contentFieldCubit,
    required this.replyToMessageContentFieldCubit,
    required this.isEditedSwitchCubit,
    required this.isDeletedSwitchCubit,
    required this.isFlaggedSwitchCubit,
    required this.messageTypeFieldCubit,
    required this.messageDeliveryStatusFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit contentFieldCubit;

  final TextFieldCubit replyToMessageContentFieldCubit;

  final SwitchCubit isEditedSwitchCubit;

  final SwitchCubit isDeletedSwitchCubit;

  final SwitchCubit isFlaggedSwitchCubit;

  final EnumOptionCubit<MessageType> messageTypeFieldCubit;

  final EnumOptionCubit<MessageDeliveryStatus> messageDeliveryStatusFieldCubit;

  // ------- Getters -------

  TextFieldCubit get contentCubit => contentFieldCubit;

  TextFieldCubit get replyToMessageContentCubit =>
      replyToMessageContentFieldCubit;

  SwitchCubit get isEditedCubit => isEditedSwitchCubit;

  SwitchCubit get isDeletedCubit => isDeletedSwitchCubit;

  SwitchCubit get isFlaggedCubit => isFlaggedSwitchCubit;

  EnumOptionCubit<MessageType> get messageTypeCubit => messageTypeFieldCubit;

  EnumOptionCubit<MessageDeliveryStatus> get messageDeliveryStatusCubit =>
      messageDeliveryStatusFieldCubit;

  // ------- Value getters -------

  String? get content => contentFieldCubit.state.value;

  String? get replyToMessageContent =>
      replyToMessageContentFieldCubit.state.value;

  bool? get isEdited => isEditedSwitchCubit.state.value;

  bool? get isDeleted => isDeletedSwitchCubit.state.value;

  bool? get isFlagged => isFlaggedSwitchCubit.state.value;

  MessageType? get messageType =>
      messageTypeFieldCubit.state.selectedOption?.type;

  MessageDeliveryStatus? get messageDeliveryStatus =>
      messageDeliveryStatusFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    contentFieldCubit.clear();

    replyToMessageContentFieldCubit.clear();

    isEditedSwitchCubit.clear();

    isDeletedSwitchCubit.clear();

    isFlaggedSwitchCubit.clear();

    messageTypeFieldCubit.unSelectOption();

    messageDeliveryStatusFieldCubit.unSelectOption();

    debugPrint('MessageFormManager | clear |'
        '\n content: ${contentFieldCubit.state.value}'
        '\n replyToMessageContent: ${replyToMessageContentFieldCubit.state.value}'
        '\n isEdited: ${isEditedSwitchCubit.state.value}'
        '\n isDeleted: ${isDeletedSwitchCubit.state.value}'
        '\n isFlagged: ${isFlaggedSwitchCubit.state.value}'
        '\n messageType: ${messageTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n messageDeliveryStatus: ${messageDeliveryStatusFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get MessageEntity from form -------
  MessageEntity? getMessageEntity({
    String? messageId,
  }) {
    // Validation is only required if creating a new message
    final bool isCreating = messageId == null;

    if (!validate(isCreating: isCreating)) return null;

    return MessageEntity(
      id: messageId,
      content: content,
      replyToMessageContent: replyToMessageContent,
      isEdited: isEdited,
      isDeleted: isDeleted,
      isFlagged: isFlagged,
      sentAt: isCreating ? DateTime.now() : null,
      messageType: messageType,
      messageDeliveryStatus: messageDeliveryStatus,
    );
  }
}
