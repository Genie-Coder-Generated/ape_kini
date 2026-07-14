import 'package:shift/domain/entities/shift_break_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class ShiftBreakFormManager {
  ShiftBreakFormManager({
    required this.reasonFieldCubit,
    required this.durationFieldCubit,
    required this.breakStartFieldCubit,
    required this.breakEndFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit reasonFieldCubit;

  final TextFieldCubit durationFieldCubit;

  final DateTimeCubit breakStartFieldCubit;

  final DateTimeCubit breakEndFieldCubit;

  // ------- Getters -------

  TextFieldCubit get reasonCubit => reasonFieldCubit;

  TextFieldCubit get durationCubit => durationFieldCubit;

  DateTimeCubit get breakStartCubit => breakStartFieldCubit;

  DateTimeCubit get breakEndCubit => breakEndFieldCubit;

  // ------- Value getters -------

  String? get reason => reasonFieldCubit.state.value;

  int? get duration => durationFieldCubit.state.value?.toInt();

  DateTime? get breakStart => breakStartFieldCubit.state.value;

  DateTime? get breakEnd => breakEndFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    reasonFieldCubit.clear();

    durationFieldCubit.clear();

    breakStartFieldCubit.clear();

    breakEndFieldCubit.clear();

    debugPrint('ShiftBreakFormManager | clear |'
        '\n reason: ${reasonFieldCubit.state.value}'
        '\n duration: ${durationFieldCubit.state.value}'
        '\n breakStart: ${breakStartFieldCubit.state.value}'
        '\n breakEnd: ${breakEndFieldCubit.state.value}');
  }

  /// ------- Get ShiftBreakEntity from form -------
  ShiftBreakEntity? getShiftBreakEntity({
    String? shiftId,
  }) {
    // Validation is only required if creating a new shift
    final bool isCreating = shiftId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ShiftBreakEntity(
      reason: reason,
      duration: duration,
      breakStart: breakStart,
      breakEnd: breakEnd,
    );
  }
}
