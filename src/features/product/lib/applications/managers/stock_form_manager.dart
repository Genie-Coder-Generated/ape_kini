import 'package:product/domain/entities/stock_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:unit/domain/entities/unit_entity.dart';

import 'package:data_parser/data_parser.dart';

class StockFormManager {
  StockFormManager({
    required this.quantityFieldCubit,
    required this.minStockAlertFieldCubit,
    required this.baseUnitQuantityFieldCubit,
    required this.inStockSwitchCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit quantityFieldCubit;

  final TextFieldCubit minStockAlertFieldCubit;

  final TextFieldCubit baseUnitQuantityFieldCubit;

  final SwitchCubit inStockSwitchCubit;

  // ------- Getters -------

  TextFieldCubit get quantityCubit => quantityFieldCubit;

  TextFieldCubit get minStockAlertCubit => minStockAlertFieldCubit;

  TextFieldCubit get baseUnitQuantityCubit => baseUnitQuantityFieldCubit;

  SwitchCubit get inStockCubit => inStockSwitchCubit;

  // ------- Value getters -------

  double? get quantity => quantityFieldCubit.state.value?.toDouble();

  double? get minStockAlert => minStockAlertFieldCubit.state.value?.toDouble();

  double? get baseUnitQuantity =>
      baseUnitQuantityFieldCubit.state.value?.toDouble();

  bool? get inStock => inStockSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    quantityFieldCubit.clear();

    minStockAlertFieldCubit.clear();

    baseUnitQuantityFieldCubit.clear();

    inStockSwitchCubit.clear();

    debugPrint('StockFormManager | clear |'
        '\n quantity: ${quantityFieldCubit.state.value}'
        '\n minStockAlert: ${minStockAlertFieldCubit.state.value}'
        '\n baseUnitQuantity: ${baseUnitQuantityFieldCubit.state.value}'
        '\n inStock: ${inStockSwitchCubit.state.value}');
  }

  /// ------- Get StockEntity from form -------
  StockEntity? getStockEntity({
    String? productId,
    UnitEntity? unit,
  }) {
    // Validation is only required if creating a new product
    final bool isCreating = productId == null;

    if (!validate(isCreating: isCreating)) return null;

    return StockEntity(
      stockId: productId,
      quantity: quantity,
      minStockAlert: minStockAlert,
      baseUnitQuantity: baseUnitQuantity,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      unit: unit,
      inStock: inStock,
    );
  }
}
