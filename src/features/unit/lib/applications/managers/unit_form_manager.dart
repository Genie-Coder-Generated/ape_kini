import 'package:unit/domain/entities/unit_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class UnitFormManager {
  UnitFormManager({
    required this.unitNameFieldCubit,
    required this.shortNameFieldCubit,
    required this.conversionFactorFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit unitNameFieldCubit;

  final TextFieldCubit shortNameFieldCubit;

  final TextFieldCubit conversionFactorFieldCubit;

  // ------- Getters -------

  TextFieldCubit get unitNameCubit => unitNameFieldCubit;

  TextFieldCubit get shortNameCubit => shortNameFieldCubit;

  TextFieldCubit get conversionFactorCubit => conversionFactorFieldCubit;

  // ------- Value getters -------

  String? get unitName => unitNameFieldCubit.state.value;

  String? get shortName => shortNameFieldCubit.state.value;

  double? get conversionFactor =>
      conversionFactorFieldCubit.state.value?.toDouble();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      unitNameFieldCubit.validate(force: isCreating),
      conversionFactorFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    unitNameFieldCubit.clear();

    shortNameFieldCubit.clear();

    conversionFactorFieldCubit.clear();

    debugPrint('UnitFormManager | clear |'
        '\n unitName: ${unitNameFieldCubit.state.value}'
        '\n shortName: ${shortNameFieldCubit.state.value}'
        '\n conversionFactor: ${conversionFactorFieldCubit.state.value}');
  }

  /// ------- Get UnitEntity from form -------
  UnitEntity? getUnitEntity({
    String? unitId,
  }) {
    // Validation is only required if creating a new unit
    final bool isCreating = unitId == null;

    if (!validate(isCreating: isCreating)) return null;

    return UnitEntity(
      unitId: unitId,
      unitName: unitName,
      shortName: shortName,
      conversionFactor: conversionFactor,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
    );
  }
}
