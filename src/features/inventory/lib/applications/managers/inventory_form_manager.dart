import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:product/domain/entities/product_snapshot_entity.dart';

import 'package:batch/domain/entities/batch_entity.dart';

import 'package:data_parser/data_parser.dart';

class InventoryFormManager {
  InventoryFormManager({
    required this.binLocationFieldCubit,
    required this.currentStockFieldCubit,
    required this.reservedStockFieldCubit,
    required this.availableStockFieldCubit,
    required this.minStockLevelFieldCubit,
    required this.reorderQuantityFieldCubit,
    required this.branchPriceFieldCubit,
    required this.isLowStockSwitchCubit,
    required this.isActiveSwitchCubit,
    required this.lastSoldAtFieldCubit,
    required this.lastRestockedAtFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit binLocationFieldCubit;

  final TextFieldCubit currentStockFieldCubit;

  final TextFieldCubit reservedStockFieldCubit;

  final TextFieldCubit availableStockFieldCubit;

  final TextFieldCubit minStockLevelFieldCubit;

  final TextFieldCubit reorderQuantityFieldCubit;

  final TextFieldCubit branchPriceFieldCubit;

  final SwitchCubit isLowStockSwitchCubit;

  final SwitchCubit isActiveSwitchCubit;

  final DateTimeCubit lastSoldAtFieldCubit;

  final DateTimeCubit lastRestockedAtFieldCubit;

  // ------- Getters -------

  TextFieldCubit get binLocationCubit => binLocationFieldCubit;

  TextFieldCubit get currentStockCubit => currentStockFieldCubit;

  TextFieldCubit get reservedStockCubit => reservedStockFieldCubit;

  TextFieldCubit get availableStockCubit => availableStockFieldCubit;

  TextFieldCubit get minStockLevelCubit => minStockLevelFieldCubit;

  TextFieldCubit get reorderQuantityCubit => reorderQuantityFieldCubit;

  TextFieldCubit get branchPriceCubit => branchPriceFieldCubit;

  SwitchCubit get isLowStockCubit => isLowStockSwitchCubit;

  SwitchCubit get isActiveCubit => isActiveSwitchCubit;

  DateTimeCubit get lastSoldAtCubit => lastSoldAtFieldCubit;

  DateTimeCubit get lastRestockedAtCubit => lastRestockedAtFieldCubit;

  // ------- Value getters -------

  String? get binLocation => binLocationFieldCubit.state.value;

  double? get currentStock => currentStockFieldCubit.state.value?.toDouble();

  double? get reservedStock => reservedStockFieldCubit.state.value?.toDouble();

  double? get availableStock =>
      availableStockFieldCubit.state.value?.toDouble();

  double? get minStockLevel => minStockLevelFieldCubit.state.value?.toDouble();

  double? get reorderQuantity =>
      reorderQuantityFieldCubit.state.value?.toDouble();

  double? get branchPrice => branchPriceFieldCubit.state.value?.toDouble();

  bool? get isLowStock => isLowStockSwitchCubit.state.value;

  bool? get isActive => isActiveSwitchCubit.state.value;

  DateTime? get lastSoldAt => lastSoldAtFieldCubit.state.value;

  DateTime? get lastRestockedAt => lastRestockedAtFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      currentStockFieldCubit.validate(force: isCreating),
      minStockLevelFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    binLocationFieldCubit.clear();

    currentStockFieldCubit.clear();

    reservedStockFieldCubit.clear();

    availableStockFieldCubit.clear();

    minStockLevelFieldCubit.clear();

    reorderQuantityFieldCubit.clear();

    branchPriceFieldCubit.clear();

    isLowStockSwitchCubit.clear();

    isActiveSwitchCubit.clear();

    lastSoldAtFieldCubit.clear();

    lastRestockedAtFieldCubit.clear();

    debugPrint('InventoryFormManager | clear |'
        '\n binLocation: ${binLocationFieldCubit.state.value}'
        '\n currentStock: ${currentStockFieldCubit.state.value}'
        '\n reservedStock: ${reservedStockFieldCubit.state.value}'
        '\n availableStock: ${availableStockFieldCubit.state.value}'
        '\n minStockLevel: ${minStockLevelFieldCubit.state.value}'
        '\n reorderQuantity: ${reorderQuantityFieldCubit.state.value}'
        '\n branchPrice: ${branchPriceFieldCubit.state.value}'
        '\n isLowStock: ${isLowStockSwitchCubit.state.value}'
        '\n isActive: ${isActiveSwitchCubit.state.value}'
        '\n lastSoldAt: ${lastSoldAtFieldCubit.state.value}'
        '\n lastRestockedAt: ${lastRestockedAtFieldCubit.state.value}');
  }

  /// ------- Get InventoryEntity from form -------
  InventoryEntity? getInventoryEntity({
    String? inventoryId,
  }) {
    // Validation is only required if creating a new inventory
    final bool isCreating = inventoryId == null;

    if (!validate(isCreating: isCreating)) return null;

    return InventoryEntity(
      batchId: inventoryId,
      binLocation: binLocation,
      currentStock: currentStock,
      reservedStock: reservedStock,
      minStockLevel: minStockLevel,
      reorderQuantity: reorderQuantity,
      branchPrice: branchPrice,
      isLowStock: isLowStock,
      isActive: isActive,
      lastSoldAt: lastSoldAt,
      lastRestockedAt: lastRestockedAt,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
    );
  }
}
