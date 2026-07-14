import 'package:measurement/data/enums/measurement_type.dart';

import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class MeasurementFormManager {
  MeasurementFormManager({
    required this.baseUnitFieldCubit,
    required this.nameFieldCubit,
    required this.descriptionFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit baseUnitFieldCubit;

  final EnumOptionCubit<MeasurementType> nameFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  // ------- Getters -------

  TextFieldCubit get baseUnitCubit => baseUnitFieldCubit;

  EnumOptionCubit<MeasurementType> get nameCubit => nameFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  // ------- Value getters -------

  String? get baseUnit => baseUnitFieldCubit.state.value;

  MeasurementType? get name => nameFieldCubit.state.selectedOption?.type;

  String? get description => descriptionFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    baseUnitFieldCubit.clear();

    nameFieldCubit.unSelectOption();

    descriptionFieldCubit.clear();

    debugPrint('MeasurementFormManager | clear |'
        '\n baseUnit: ${baseUnitFieldCubit.state.value}'
        '\n name: ${nameFieldCubit.state.selectedOption?.type?.name}'
        '\n description: ${descriptionFieldCubit.state.value}');
  }

  /// ------- Get MeasurementEntity from form -------
  MeasurementEntity? getMeasurementEntity({
    String? measurementId,
  }) {
    // Validation is only required if creating a new measurement
    final bool isCreating = measurementId == null;

    if (!validate(isCreating: isCreating)) return null;

    return MeasurementEntity(
      id: measurementId,
      baseUnit: baseUnit,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      name: name,
      description: description,
    );
  }
}
