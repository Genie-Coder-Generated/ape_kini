import 'package:support_ticket/domain/entities/ticket_response_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

class TicketResponseFormManager {
  TicketResponseFormManager({
    required this.isInternalSwitchCubit,
    required this.messageFieldCubit,
  });

  // ------- Declare Fields -------

  final SwitchCubit isInternalSwitchCubit;

  final TextFieldCubit messageFieldCubit;

  // ------- Getters -------

  SwitchCubit get isInternalCubit => isInternalSwitchCubit;

  TextFieldCubit get messageCubit => messageFieldCubit;

  // ------- Value getters -------

  bool? get isInternal => isInternalSwitchCubit.state.value;

  String? get message => messageFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    isInternalSwitchCubit.clear();

    messageFieldCubit.clear();

    debugPrint('TicketResponseFormManager | clear |'
        '\n isInternal: ${isInternalSwitchCubit.state.value}'
        '\n message: ${messageFieldCubit.state.value}');
  }

  /// ------- Get TicketResponseEntity from form -------
  TicketResponseEntity? getTicketResponseEntity({
    String? supportTicketId,
  }) {
    // Validation is only required if creating a new supportTicket
    final bool isCreating = supportTicketId == null;

    if (!validate(isCreating: isCreating)) return null;

    return TicketResponseEntity(
      responseId: supportTicketId,
      isInternal: isInternal,
      createdAt: isCreating ? DateTime.now() : null,
      message: message,
    );
  }
}
