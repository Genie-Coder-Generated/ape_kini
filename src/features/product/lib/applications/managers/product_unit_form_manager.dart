import 'package:product/domain/entities/product_unit_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class ProductUnitFormManager {
  ProductUnitFormManager({
    required this.conversionFactorFieldCubit,
    required this.nameFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit conversionFactorFieldCubit;

  final TextFieldCubit nameFieldCubit;

  // ------- Getters -------

  TextFieldCubit get conversionFactorCubit => conversionFactorFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  // ------- Value getters -------

  double? get conversionFactor =>
      conversionFactorFieldCubit.state.value?.toDouble();

  String? get name => nameFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    conversionFactorFieldCubit.clear();

    nameFieldCubit.clear();

    debugPrint('ProductUnitFormManager | clear |'
        '\n conversionFactor: ${conversionFactorFieldCubit.state.value}'
        '\n name: ${nameFieldCubit.state.value}');
  }

  /// ------- Get ProductUnitEntity from form -------
  ProductUnitEntity? getProductUnitEntity({
    String? productId,
  }) {
    // Validation is only required if creating a new product
    final bool isCreating = productId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ProductUnitEntity(
      conversionFactor: conversionFactor,
      name: name,
    );
  }
}
