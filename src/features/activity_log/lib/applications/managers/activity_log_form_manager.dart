import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

class ActivityLogFormManager {
  ActivityLogFormManager({
    required this.actionFieldCubit,
    required this.entityTypeFieldCubit,
    required this.ipAddressFieldCubit,
    required this.changesFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit actionFieldCubit;

  final TextFieldCubit entityTypeFieldCubit;

  final TextFieldCubit ipAddressFieldCubit;

  final TextFieldCubit changesFieldCubit;

  // ------- Getters -------

  TextFieldCubit get actionCubit => actionFieldCubit;

  TextFieldCubit get entityTypeCubit => entityTypeFieldCubit;

  TextFieldCubit get ipAddressCubit => ipAddressFieldCubit;

  TextFieldCubit get changesCubit => changesFieldCubit;

  // ------- Value getters -------

  String? get action => actionFieldCubit.state.value;

  String? get entityType => entityTypeFieldCubit.state.value;

  String? get ipAddress => ipAddressFieldCubit.state.value;

  String? get changes => changesFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    actionFieldCubit.clear();

    entityTypeFieldCubit.clear();

    ipAddressFieldCubit.clear();

    changesFieldCubit.clear();

    debugPrint('ActivityLogFormManager | clear |'
        '\n action: ${actionFieldCubit.state.value}'
        '\n entityType: ${entityTypeFieldCubit.state.value}'
        '\n ipAddress: ${ipAddressFieldCubit.state.value}'
        '\n changes: ${changesFieldCubit.state.value}');
  }

  /// ------- Get ActivityLogEntity from form -------
  ActivityLogEntity? getActivityLogEntity({
    String? activityLogId,
  }) {
    // Validation is only required if creating a new activityLog
    final bool isCreating = activityLogId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ActivityLogEntity(
      id: activityLogId,
      action: action,
      entityType: entityType,
      ipAddress: ipAddress,
      createdAt: isCreating ? DateTime.now() : null,
      changes: changes,
    );
  }
}
