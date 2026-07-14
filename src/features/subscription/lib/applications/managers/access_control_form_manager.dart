import 'package:subscription/domain/entities/access_control_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class AccessControlFormManager {
  AccessControlFormManager({
    required this.readOnlyInGraceSwitchCubit,
    required this.allowExportSwitchCubit,
  });

  // ------- Declare Fields -------

  final SwitchCubit readOnlyInGraceSwitchCubit;

  final SwitchCubit allowExportSwitchCubit;

  // ------- Getters -------

  SwitchCubit get readOnlyInGraceCubit => readOnlyInGraceSwitchCubit;

  SwitchCubit get allowExportCubit => allowExportSwitchCubit;

  // ------- Value getters -------

  bool? get readOnlyInGrace => readOnlyInGraceSwitchCubit.state.value;

  bool? get allowExport => allowExportSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    readOnlyInGraceSwitchCubit.clear();

    allowExportSwitchCubit.clear();

    debugPrint('AccessControlFormManager | clear |'
        '\n readOnlyInGrace: ${readOnlyInGraceSwitchCubit.state.value}'
        '\n allowExport: ${allowExportSwitchCubit.state.value}');
  }

  /// ------- Get AccessControlEntity from form -------
  AccessControlEntity? getAccessControlEntity({
    String? subscriptionId,
  }) {
    // Validation is only required if creating a new subscription
    final bool isCreating = subscriptionId == null;

    if (!validate(isCreating: isCreating)) return null;

    return AccessControlEntity(
      readOnlyInGrace: readOnlyInGrace,
      allowExport: allowExport,
    );
  }
}
