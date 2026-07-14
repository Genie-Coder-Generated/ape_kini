import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:sell_transaction/domain/entities/sell_transaction_batch_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:product/applications/managers/selling_unit_form_manager.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:data_parser/data_parser.dart';

class SellTransactionFormManager {
  SellTransactionFormManager({
    required this.quantityInSellingUnitFieldCubit,
    required this.quantitySoldInBaseUnitFieldCubit,
    required this.totalDiscountFieldCubit,
    required this.offerFreeQuantityFieldCubit,
    required this.vatAmountFieldCubit,
    required this.grossRevenueFieldCubit,
    required this.totalPaidFieldCubit,
    required this.totalCostFieldCubit,
    required this.profitFieldCubit,
    required this.sellingUnitFormManager,
  });

  // ------- Declare Fields -------

  final TextFieldCubit quantityInSellingUnitFieldCubit;

  final TextFieldCubit quantitySoldInBaseUnitFieldCubit;

  final TextFieldCubit totalDiscountFieldCubit;

  final TextFieldCubit offerFreeQuantityFieldCubit;

  final TextFieldCubit vatAmountFieldCubit;

  final TextFieldCubit grossRevenueFieldCubit;

  final TextFieldCubit totalPaidFieldCubit;

  final TextFieldCubit totalCostFieldCubit;

  final TextFieldCubit profitFieldCubit;

  final SellingUnitFormManager sellingUnitFormManager;

  // ------- Getters -------

  TextFieldCubit get quantityInSellingUnitCubit =>
      quantityInSellingUnitFieldCubit;

  TextFieldCubit get quantitySoldInBaseUnitCubit =>
      quantitySoldInBaseUnitFieldCubit;

  TextFieldCubit get totalDiscountCubit => totalDiscountFieldCubit;

  TextFieldCubit get offerFreeQuantityCubit => offerFreeQuantityFieldCubit;

  TextFieldCubit get vatAmountCubit => vatAmountFieldCubit;

  TextFieldCubit get grossRevenueCubit => grossRevenueFieldCubit;

  TextFieldCubit get totalPaidCubit => totalPaidFieldCubit;

  TextFieldCubit get totalCostCubit => totalCostFieldCubit;

  TextFieldCubit get profitCubit => profitFieldCubit;

  SellingUnitFormManager get sellingUnitManager => sellingUnitFormManager;

  // ------- Value getters -------

  double? get quantityInSellingUnit =>
      quantityInSellingUnitFieldCubit.state.value?.toDouble();

  double? get quantitySoldInBaseUnit =>
      quantitySoldInBaseUnitFieldCubit.state.value?.toDouble();

  double? get totalDiscount => totalDiscountFieldCubit.state.value?.toDouble();

  int? get offerFreeQuantity =>
      offerFreeQuantityFieldCubit.state.value?.toInt();

  double? get vatAmount => vatAmountFieldCubit.state.value?.toDouble();

  double? get grossRevenue => grossRevenueFieldCubit.state.value?.toDouble();

  double? get totalPaid => totalPaidFieldCubit.state.value?.toDouble();

  double? get totalCost => totalCostFieldCubit.state.value?.toDouble();

  double? get profit => profitFieldCubit.state.value?.toDouble();

  SellingUnitEntity? get sellingUnit =>
      sellingUnitFormManager.getSellingUnitEntity();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      quantityInSellingUnitFieldCubit.validate(force: isCreating),
      quantitySoldInBaseUnitFieldCubit.validate(force: isCreating),
      sellingUnitFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    quantityInSellingUnitFieldCubit.clear();

    quantitySoldInBaseUnitFieldCubit.clear();

    totalDiscountFieldCubit.clear();

    offerFreeQuantityFieldCubit.clear();

    vatAmountFieldCubit.clear();

    grossRevenueFieldCubit.clear();

    totalPaidFieldCubit.clear();

    totalCostFieldCubit.clear();

    profitFieldCubit.clear();

    sellingUnitFormManager.clear();

    debugPrint('SellTransactionFormManager | clear |'
        '\n quantityInSellingUnit: ${quantityInSellingUnitFieldCubit.state.value}'
        '\n quantitySoldInBaseUnit: ${quantitySoldInBaseUnitFieldCubit.state.value}'
        '\n totalDiscount: ${totalDiscountFieldCubit.state.value}'
        '\n offerFreeQuantity: ${offerFreeQuantityFieldCubit.state.value}'
        '\n vatAmount: ${vatAmountFieldCubit.state.value}'
        '\n grossRevenue: ${grossRevenueFieldCubit.state.value}'
        '\n totalPaid: ${totalPaidFieldCubit.state.value}'
        '\n totalCost: ${totalCostFieldCubit.state.value}'
        '\n profit: ${profitFieldCubit.state.value}');
  }

  /// ------- Get SellTransactionEntity from form -------
  SellTransactionEntity? getSellTransactionEntity({
    String? sellTransactionId,
  }) {
    // Validation is only required if creating a new sellTransaction
    final bool isCreating = sellTransactionId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SellTransactionEntity(
      transactionId: sellTransactionId,
      quantityInSellingUnit: quantityInSellingUnit,
      quantitySoldInBaseUnit: quantitySoldInBaseUnit,
      totalDiscount: totalDiscount,
      offerFreeQuantity: offerFreeQuantity,
      vatAmount: vatAmount,
      soldAt: isCreating ? DateTime.now() : null,
      sellingUnit: sellingUnit,
    );
  }
}
