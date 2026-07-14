import 'package:batch/domain/entities/batch_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:product/applications/managers/selling_unit_form_manager.dart';

import 'package:data_parser/data_parser.dart';

class BatchFormManager {
  BatchFormManager({
    required this.purchaseQuantityFieldCubit,
    required this.purchaseCostTotalFieldCubit,
    required this.vatAmountFieldCubit,
    required this.transportCostFieldCubit,
    required this.handlingCostFieldCubit,
    required this.totalCostFieldCubit,
    required this.purchaseCostPerUnitFieldCubit,
    required this.baseUnitCostFieldCubit,
    required this.purchaseQuantityInBaseUnitFieldCubit,
    required this.remainingQuantityInBaseUnitFieldCubit,
    required this.expiredDateFieldCubit,
    required this.lastSoldAtFieldCubit,
    required this.purchaseUnitFormManager,
  });

  // ------- Declare Fields -------

  final TextFieldCubit purchaseQuantityFieldCubit;

  final TextFieldCubit purchaseCostTotalFieldCubit;

  final TextFieldCubit vatAmountFieldCubit;

  final TextFieldCubit transportCostFieldCubit;

  final TextFieldCubit handlingCostFieldCubit;

  final TextFieldCubit totalCostFieldCubit;

  final TextFieldCubit purchaseCostPerUnitFieldCubit;

  final TextFieldCubit baseUnitCostFieldCubit;

  final TextFieldCubit purchaseQuantityInBaseUnitFieldCubit;

  final TextFieldCubit remainingQuantityInBaseUnitFieldCubit;

  final DateTimeCubit expiredDateFieldCubit;

  final DateTimeCubit lastSoldAtFieldCubit;

  final SellingUnitFormManager purchaseUnitFormManager;

  // ------- Getters -------

  TextFieldCubit get purchaseQuantityCubit => purchaseQuantityFieldCubit;

  TextFieldCubit get purchaseCostTotalCubit => purchaseCostTotalFieldCubit;

  TextFieldCubit get vatAmountCubit => vatAmountFieldCubit;

  TextFieldCubit get transportCostCubit => transportCostFieldCubit;

  TextFieldCubit get handlingCostCubit => handlingCostFieldCubit;

  TextFieldCubit get totalCostCubit => totalCostFieldCubit;

  TextFieldCubit get purchaseCostPerUnitCubit => purchaseCostPerUnitFieldCubit;

  TextFieldCubit get baseUnitCostCubit => baseUnitCostFieldCubit;

  TextFieldCubit get purchaseQuantityInBaseUnitCubit =>
      purchaseQuantityInBaseUnitFieldCubit;

  TextFieldCubit get remainingQuantityInBaseUnitCubit =>
      remainingQuantityInBaseUnitFieldCubit;

  DateTimeCubit get expiredDateCubit => expiredDateFieldCubit;

  DateTimeCubit get lastSoldAtCubit => lastSoldAtFieldCubit;

  SellingUnitFormManager get purchaseUnitManager => purchaseUnitFormManager;

  // ------- Value getters -------

  double? get purchaseQuantity =>
      purchaseQuantityFieldCubit.state.value?.toDouble();

  double? get purchaseCostTotal =>
      purchaseCostTotalFieldCubit.state.value?.toDouble();

  double? get vatAmount => vatAmountFieldCubit.state.value?.toDouble();

  double? get transportCost => transportCostFieldCubit.state.value?.toDouble();

  double? get handlingCost => handlingCostFieldCubit.state.value?.toDouble();

  double? get totalCost => totalCostFieldCubit.state.value?.toDouble();

  double? get purchaseCostPerUnit =>
      purchaseCostPerUnitFieldCubit.state.value?.toDouble();

  double? get baseUnitCost => baseUnitCostFieldCubit.state.value?.toDouble();

  double? get purchaseQuantityInBaseUnit =>
      purchaseQuantityInBaseUnitFieldCubit.state.value?.toDouble();

  double? get remainingQuantityInBaseUnit =>
      remainingQuantityInBaseUnitFieldCubit.state.value?.toDouble();

  DateTime? get expiredDate => expiredDateFieldCubit.state.value;

  DateTime? get lastSoldAt => lastSoldAtFieldCubit.state.value;

  SellingUnitEntity? get purchaseUnit =>
      purchaseUnitFormManager.getSellingUnitEntity();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      purchaseQuantityFieldCubit.validate(force: isCreating),
      purchaseCostTotalFieldCubit.validate(force: isCreating),
      purchaseUnitFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    purchaseQuantityFieldCubit.clear();

    purchaseCostTotalFieldCubit.clear();

    vatAmountFieldCubit.clear();

    transportCostFieldCubit.clear();

    handlingCostFieldCubit.clear();

    totalCostFieldCubit.clear();

    purchaseCostPerUnitFieldCubit.clear();

    baseUnitCostFieldCubit.clear();

    purchaseQuantityInBaseUnitFieldCubit.clear();

    remainingQuantityInBaseUnitFieldCubit.clear();

    expiredDateFieldCubit.clear();

    lastSoldAtFieldCubit.clear();

    purchaseUnitFormManager.clear();

    debugPrint('BatchFormManager | clear |'
        '\n purchaseQuantity: ${purchaseQuantityFieldCubit.state.value}'
        '\n purchaseCostTotal: ${purchaseCostTotalFieldCubit.state.value}'
        '\n vatAmount: ${vatAmountFieldCubit.state.value}'
        '\n transportCost: ${transportCostFieldCubit.state.value}'
        '\n handlingCost: ${handlingCostFieldCubit.state.value}'
        '\n totalCost: ${totalCostFieldCubit.state.value}'
        '\n purchaseCostPerUnit: ${purchaseCostPerUnitFieldCubit.state.value}'
        '\n baseUnitCost: ${baseUnitCostFieldCubit.state.value}'
        '\n purchaseQuantityInBaseUnit: ${purchaseQuantityInBaseUnitFieldCubit.state.value}'
        '\n remainingQuantityInBaseUnit: ${remainingQuantityInBaseUnitFieldCubit.state.value}'
        '\n expiredDate: ${expiredDateFieldCubit.state.value}'
        '\n lastSoldAt: ${lastSoldAtFieldCubit.state.value}');
  }

  /// ------- Get BatchEntity from form -------
  BatchEntity? getBatchEntity({
    String? batchId,
  }) {
    // Validation is only required if creating a new batch
    final bool isCreating = batchId == null;

    if (!validate(isCreating: isCreating)) return null;

    return BatchEntity(
      batchId: batchId,
      purchaseQuantity: purchaseQuantity,
      purchaseCostTotal: purchaseCostTotal,
      vatAmount: vatAmount,
      transportCost: transportCost,
      handlingCost: handlingCost,
      expiredDate: expiredDate,
      lastSoldAt: lastSoldAt,
      purchaseAt: isCreating ? DateTime.now() : null,
      purchaseUnit: purchaseUnit,
    );
  }
}
