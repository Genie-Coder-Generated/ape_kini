import 'package:inventory_adjustment/data/enums/adjustment_type.dart';

import 'package:inventory_adjustment/data/enums/adjustment_reason.dart';

import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:data_parser/data_parser.dart';

class InventoryAdjustmentFormManager {
  InventoryAdjustmentFormManager({
    required this.variantNameFieldCubit,
    required this.batchNumberFieldCubit,
    required this.previousQuantityFieldCubit,
    required this.adjustedQuantityFieldCubit,
    required this.newQuantityFieldCubit,
    required this.unitCostFieldCubit,
    required this.totalValueFieldCubit,
    required this.adjustmentTypeFieldCubit,
    required this.reasonFieldCubit,
    required this.notesFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit variantNameFieldCubit;

  final TextFieldCubit batchNumberFieldCubit;

  final TextFieldCubit previousQuantityFieldCubit;

  final TextFieldCubit adjustedQuantityFieldCubit;

  final TextFieldCubit newQuantityFieldCubit;

  final TextFieldCubit unitCostFieldCubit;

  final TextFieldCubit totalValueFieldCubit;

  final EnumOptionCubit<AdjustmentType> adjustmentTypeFieldCubit;

  final EnumOptionCubit<AdjustmentReason> reasonFieldCubit;

  final TextFieldCubit notesFieldCubit;

  // ------- Getters -------

  TextFieldCubit get variantNameCubit => variantNameFieldCubit;

  TextFieldCubit get batchNumberCubit => batchNumberFieldCubit;

  TextFieldCubit get previousQuantityCubit => previousQuantityFieldCubit;

  TextFieldCubit get adjustedQuantityCubit => adjustedQuantityFieldCubit;

  TextFieldCubit get newQuantityCubit => newQuantityFieldCubit;

  TextFieldCubit get unitCostCubit => unitCostFieldCubit;

  TextFieldCubit get totalValueCubit => totalValueFieldCubit;

  EnumOptionCubit<AdjustmentType> get adjustmentTypeCubit =>
      adjustmentTypeFieldCubit;

  EnumOptionCubit<AdjustmentReason> get reasonCubit => reasonFieldCubit;

  TextFieldCubit get notesCubit => notesFieldCubit;

  // ------- Value getters -------

  String? get variantName => variantNameFieldCubit.state.value;

  String? get batchNumber => batchNumberFieldCubit.state.value;

  double? get previousQuantity =>
      previousQuantityFieldCubit.state.value?.toDouble();

  double? get adjustedQuantity =>
      adjustedQuantityFieldCubit.state.value?.toDouble();

  double? get newQuantity => newQuantityFieldCubit.state.value?.toDouble();

  double? get unitCost => unitCostFieldCubit.state.value?.toDouble();

  double? get totalValue => totalValueFieldCubit.state.value?.toDouble();

  AdjustmentType? get adjustmentType =>
      adjustmentTypeFieldCubit.state.selectedOption?.type;

  AdjustmentReason? get reason => reasonFieldCubit.state.selectedOption?.type;

  String? get notes => notesFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    variantNameFieldCubit.clear();

    batchNumberFieldCubit.clear();

    previousQuantityFieldCubit.clear();

    adjustedQuantityFieldCubit.clear();

    newQuantityFieldCubit.clear();

    unitCostFieldCubit.clear();

    totalValueFieldCubit.clear();

    adjustmentTypeFieldCubit.unSelectOption();

    reasonFieldCubit.unSelectOption();

    notesFieldCubit.clear();

    debugPrint('InventoryAdjustmentFormManager | clear |'
        '\n variantName: ${variantNameFieldCubit.state.value}'
        '\n batchNumber: ${batchNumberFieldCubit.state.value}'
        '\n previousQuantity: ${previousQuantityFieldCubit.state.value}'
        '\n adjustedQuantity: ${adjustedQuantityFieldCubit.state.value}'
        '\n newQuantity: ${newQuantityFieldCubit.state.value}'
        '\n unitCost: ${unitCostFieldCubit.state.value}'
        '\n totalValue: ${totalValueFieldCubit.state.value}'
        '\n adjustmentType: ${adjustmentTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n reason: ${reasonFieldCubit.state.selectedOption?.type?.name}'
        '\n notes: ${notesFieldCubit.state.value}');
  }

  /// ------- Get InventoryAdjustmentEntity from form -------
  InventoryAdjustmentEntity? getInventoryAdjustmentEntity({
    String? inventoryAdjustmentId,
  }) {
    // Validation is only required if creating a new inventoryAdjustment
    final bool isCreating = inventoryAdjustmentId == null;

    if (!validate(isCreating: isCreating)) return null;

    return InventoryAdjustmentEntity(
      id: inventoryAdjustmentId,
      variantName: variantName,
      batchNumber: batchNumber,
      previousQuantity: previousQuantity,
      adjustedQuantity: adjustedQuantity,
      newQuantity: newQuantity,
      unitCost: unitCost,
      totalValue: totalValue,
      createdAt: isCreating ? DateTime.now() : null,
      adjustmentType: adjustmentType,
      reason: reason,
      notes: notes,
    );
  }
}
