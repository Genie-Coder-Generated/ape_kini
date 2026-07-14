import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:product/domain/entities/product_snapshot_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:product/applications/managers/selling_unit_form_manager.dart';

import 'package:data_parser/data_parser.dart';

class CartItemFormManager {
  CartItemFormManager({
    required this.quantityFieldCubit,
    required this.totalWeightFieldCubit,
    required this.subTotalFieldCubit,
    required this.totalDiscountFieldCubit,
    required this.totalVatFieldCubit,
    required this.grandTotalFieldCubit,
    required this.selectedUnitFormManager,
  });

  // ------- Declare Fields -------

  final TextFieldCubit quantityFieldCubit;

  final TextFieldCubit totalWeightFieldCubit;

  final TextFieldCubit subTotalFieldCubit;

  final TextFieldCubit totalDiscountFieldCubit;

  final TextFieldCubit totalVatFieldCubit;

  final TextFieldCubit grandTotalFieldCubit;

  final SellingUnitFormManager selectedUnitFormManager;

  // ------- Getters -------

  TextFieldCubit get quantityCubit => quantityFieldCubit;

  TextFieldCubit get totalWeightCubit => totalWeightFieldCubit;

  TextFieldCubit get subTotalCubit => subTotalFieldCubit;

  TextFieldCubit get totalDiscountCubit => totalDiscountFieldCubit;

  TextFieldCubit get totalVatCubit => totalVatFieldCubit;

  TextFieldCubit get grandTotalCubit => grandTotalFieldCubit;

  SellingUnitFormManager get selectedUnitManager => selectedUnitFormManager;

  // ------- Value getters -------

  double? get quantity => quantityFieldCubit.state.value?.toDouble();

  double? get totalWeight => totalWeightFieldCubit.state.value?.toDouble();

  double? get subTotal => subTotalFieldCubit.state.value?.toDouble();

  double? get totalDiscount => totalDiscountFieldCubit.state.value?.toDouble();

  double? get totalVat => totalVatFieldCubit.state.value?.toDouble();

  double? get grandTotal => grandTotalFieldCubit.state.value?.toDouble();

  SellingUnitEntity? get selectedUnit =>
      selectedUnitFormManager.getSellingUnitEntity();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      selectedUnitFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    quantityFieldCubit.clear();

    totalWeightFieldCubit.clear();

    subTotalFieldCubit.clear();

    totalDiscountFieldCubit.clear();

    totalVatFieldCubit.clear();

    grandTotalFieldCubit.clear();

    selectedUnitFormManager.clear();

    debugPrint('CartItemFormManager | clear |'
        '\n quantity: ${quantityFieldCubit.state.value}'
        '\n totalWeight: ${totalWeightFieldCubit.state.value}'
        '\n subTotal: ${subTotalFieldCubit.state.value}'
        '\n totalDiscount: ${totalDiscountFieldCubit.state.value}'
        '\n totalVat: ${totalVatFieldCubit.state.value}'
        '\n grandTotal: ${grandTotalFieldCubit.state.value}');
  }

  /// ------- Get CartItemEntity from form -------
  CartItemEntity? getCartItemEntity({
    String? cartItemId,
  }) {
    // Validation is only required if creating a new cartItem
    final bool isCreating = cartItemId == null;

    if (!validate(isCreating: isCreating)) return null;

    return CartItemEntity(
      id: cartItemId,
      quantity: quantity,
      totalWeight: totalWeight,
      subTotal: subTotal,
      totalDiscount: totalDiscount,
      totalVat: totalVat,
      grandTotal: grandTotal,
      addedAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      selectedUnit: selectedUnit,
    );
  }
}
