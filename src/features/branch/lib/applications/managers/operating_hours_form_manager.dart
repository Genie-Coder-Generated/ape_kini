import 'package:branch/domain/entities/operating_hours_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class OperatingHoursFormManager {
  OperatingHoursFormManager({
    required this.dayFieldCubit,
    required this.openTimeFieldCubit,
    required this.closeTimeFieldCubit,
    required this.isClosedSwitchCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit dayFieldCubit;

  final TextFieldCubit openTimeFieldCubit;

  final TextFieldCubit closeTimeFieldCubit;

  final SwitchCubit isClosedSwitchCubit;

  // ------- Getters -------

  TextFieldCubit get dayCubit => dayFieldCubit;

  TextFieldCubit get openTimeCubit => openTimeFieldCubit;

  TextFieldCubit get closeTimeCubit => closeTimeFieldCubit;

  SwitchCubit get isClosedCubit => isClosedSwitchCubit;

  // ------- Value getters -------

  String? get day => dayFieldCubit.state.value;

  String? get openTime => openTimeFieldCubit.state.value;

  String? get closeTime => closeTimeFieldCubit.state.value;

  bool? get isClosed => isClosedSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    dayFieldCubit.clear();

    openTimeFieldCubit.clear();

    closeTimeFieldCubit.clear();

    isClosedSwitchCubit.clear();

    debugPrint('OperatingHoursFormManager | clear |'
        '\n day: ${dayFieldCubit.state.value}'
        '\n openTime: ${openTimeFieldCubit.state.value}'
        '\n closeTime: ${closeTimeFieldCubit.state.value}'
        '\n isClosed: ${isClosedSwitchCubit.state.value}');
  }

  /// ------- Get OperatingHoursEntity from form -------
  OperatingHoursEntity? getOperatingHoursEntity({
    String? branchId,
  }) {
    // Validation is only required if creating a new branch
    final bool isCreating = branchId == null;

    if (!validate(isCreating: isCreating)) return null;

    return OperatingHoursEntity(
      day: day,
      openTime: openTime,
      closeTime: closeTime,
      isClosed: isClosed,
    );
  }
}
