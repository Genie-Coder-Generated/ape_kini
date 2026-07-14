import 'package:measurement/data/enums/measurement_type.dart';

import 'package:product/domain/entities/selling_measurement_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

class SellingMeasurementFormManager {
  SellingMeasurementFormManager({
    required this.nameFieldCubit,
    required this.descriptionFieldCubit,
    required this.defaultUnitIdFieldCubit,
    required this.baseUnitIdFieldCubit,
  });

  // ------- Declare Fields -------

  final EnumOptionCubit<MeasurementType> nameFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  final TextFieldCubit defaultUnitIdFieldCubit;

  final TextFieldCubit baseUnitIdFieldCubit;

  // ------- Getters -------

  EnumOptionCubit<MeasurementType> get nameCubit => nameFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  TextFieldCubit get defaultUnitIdCubit => defaultUnitIdFieldCubit;

  TextFieldCubit get baseUnitIdCubit => baseUnitIdFieldCubit;

  // ------- Value getters -------

  MeasurementType? get name => nameFieldCubit.state.selectedOption?.type;

  String? get description => descriptionFieldCubit.state.value;

  String? get defaultUnitId => defaultUnitIdFieldCubit.state.value;

  String? get baseUnitId => baseUnitIdFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    nameFieldCubit.unSelectOption();

    descriptionFieldCubit.clear();

    defaultUnitIdFieldCubit.clear();

    baseUnitIdFieldCubit.clear();

    debugPrint('SellingMeasurementFormManager | clear |'
        '\n name: ${nameFieldCubit.state.selectedOption?.type?.name}'
        '\n description: ${descriptionFieldCubit.state.value}'
        '\n defaultUnitId: ${defaultUnitIdFieldCubit.state.value}'
        '\n baseUnitId: ${baseUnitIdFieldCubit.state.value}');
  }

  /// ------- Get SellingMeasurementEntity from form -------
  SellingMeasurementEntity? getSellingMeasurementEntity({
    String? productId,
  }) {
    // Validation is only required if creating a new product
    final bool isCreating = productId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SellingMeasurementEntity(
      id: productId,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      name: name,
      description: description,
      defaultUnitId: defaultUnitId,
      baseUnitId: baseUnitId,
    );
  }
}
