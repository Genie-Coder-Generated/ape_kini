import 'package:inventory_adjustment/domain/entities/inventory_adjustment_item_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class InventoryAdjustmentItemFormManager {
  InventoryAdjustmentItemFormManager({
    required this.productNameFieldCubit,
    required this.previousQuantityFieldCubit,
    required this.adjustedQuantityFieldCubit,
    required this.newQuantityFieldCubit,
    required this.unitCostFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit productNameFieldCubit;

  final TextFieldCubit previousQuantityFieldCubit;

  final TextFieldCubit adjustedQuantityFieldCubit;

  final TextFieldCubit newQuantityFieldCubit;

  final TextFieldCubit unitCostFieldCubit;

  // ------- Getters -------

  TextFieldCubit get productNameCubit => productNameFieldCubit;

  TextFieldCubit get previousQuantityCubit => previousQuantityFieldCubit;

  TextFieldCubit get adjustedQuantityCubit => adjustedQuantityFieldCubit;

  TextFieldCubit get newQuantityCubit => newQuantityFieldCubit;

  TextFieldCubit get unitCostCubit => unitCostFieldCubit;

  // ------- Value getters -------

  String? get productName => productNameFieldCubit.state.value;

  double? get previousQuantity =>
      previousQuantityFieldCubit.state.value?.toDouble();

  double? get adjustedQuantity =>
      adjustedQuantityFieldCubit.state.value?.toDouble();

  double? get newQuantity => newQuantityFieldCubit.state.value?.toDouble();

  double? get unitCost => unitCostFieldCubit.state.value?.toDouble();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    productNameFieldCubit.clear();

    previousQuantityFieldCubit.clear();

    adjustedQuantityFieldCubit.clear();

    newQuantityFieldCubit.clear();

    unitCostFieldCubit.clear();

    debugPrint('InventoryAdjustmentItemFormManager | clear |'
        '\n productName: ${productNameFieldCubit.state.value}'
        '\n previousQuantity: ${previousQuantityFieldCubit.state.value}'
        '\n adjustedQuantity: ${adjustedQuantityFieldCubit.state.value}'
        '\n newQuantity: ${newQuantityFieldCubit.state.value}'
        '\n unitCost: ${unitCostFieldCubit.state.value}');
  }

  /// ------- Get InventoryAdjustmentItemEntity from form -------
  InventoryAdjustmentItemEntity? getInventoryAdjustmentItemEntity({
    String? inventoryAdjustmentId,
  }) {
    // Validation is only required if creating a new inventoryAdjustment
    final bool isCreating = inventoryAdjustmentId == null;

    if (!validate(isCreating: isCreating)) return null;

    return InventoryAdjustmentItemEntity(
      productName: productName,
      previousQuantity: previousQuantity,
      adjustedQuantity: adjustedQuantity,
      newQuantity: newQuantity,
      unitCost: unitCost,
    );
  }
}
