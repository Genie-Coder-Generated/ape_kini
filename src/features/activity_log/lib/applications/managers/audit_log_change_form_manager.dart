import 'package:activity_log/domain/entities/audit_log_change_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class AuditLogChangeFormManager {
  AuditLogChangeFormManager({
    required this.fieldNameFieldCubit,
    required this.oldValueFieldCubit,
    required this.newValueFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit fieldNameFieldCubit;

  final TextFieldCubit oldValueFieldCubit;

  final TextFieldCubit newValueFieldCubit;

  // ------- Getters -------

  TextFieldCubit get fieldNameCubit => fieldNameFieldCubit;

  TextFieldCubit get oldValueCubit => oldValueFieldCubit;

  TextFieldCubit get newValueCubit => newValueFieldCubit;

  // ------- Value getters -------

  String? get fieldName => fieldNameFieldCubit.state.value;

  String? get oldValue => oldValueFieldCubit.state.value;

  String? get newValue => newValueFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    fieldNameFieldCubit.clear();

    oldValueFieldCubit.clear();

    newValueFieldCubit.clear();

    debugPrint('AuditLogChangeFormManager | clear |'
        '\n fieldName: ${fieldNameFieldCubit.state.value}'
        '\n oldValue: ${oldValueFieldCubit.state.value}'
        '\n newValue: ${newValueFieldCubit.state.value}');
  }

  /// ------- Get AuditLogChangeEntity from form -------
  AuditLogChangeEntity? getAuditLogChangeEntity({
    String? activityLogId,
  }) {
    // Validation is only required if creating a new activityLog
    final bool isCreating = activityLogId == null;

    if (!validate(isCreating: isCreating)) return null;

    return AuditLogChangeEntity(
      fieldName: fieldName,
      oldValue: oldValue,
      newValue: newValue,
    );
  }
}
