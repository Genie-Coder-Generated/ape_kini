import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:data_parser/data_parser.dart';

class OrderItemFormManager {
  OrderItemFormManager({
    required this.grandTotalFieldCubit,
    required this.deliveredQuantityGrandTotalFieldCubit,
    required this.orderedQuantityFieldCubit,
    required this.deliveredQuantityFieldCubit,
    required this.totalPriceFieldCubit,
    required this.totalDiscountFieldCubit,
    required this.totalVatFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit grandTotalFieldCubit;

  final TextFieldCubit deliveredQuantityGrandTotalFieldCubit;

  final TextFieldCubit orderedQuantityFieldCubit;

  final TextFieldCubit deliveredQuantityFieldCubit;

  final TextFieldCubit totalPriceFieldCubit;

  final TextFieldCubit totalDiscountFieldCubit;

  final TextFieldCubit totalVatFieldCubit;

  // ------- Getters -------

  TextFieldCubit get grandTotalCubit => grandTotalFieldCubit;

  TextFieldCubit get deliveredQuantityGrandTotalCubit =>
      deliveredQuantityGrandTotalFieldCubit;

  TextFieldCubit get orderedQuantityCubit => orderedQuantityFieldCubit;

  TextFieldCubit get deliveredQuantityCubit => deliveredQuantityFieldCubit;

  TextFieldCubit get totalPriceCubit => totalPriceFieldCubit;

  TextFieldCubit get totalDiscountCubit => totalDiscountFieldCubit;

  TextFieldCubit get totalVatCubit => totalVatFieldCubit;

  // ------- Value getters -------

  double? get grandTotal => grandTotalFieldCubit.state.value?.toDouble();

  double? get deliveredQuantityGrandTotal =>
      deliveredQuantityGrandTotalFieldCubit.state.value?.toDouble();

  double? get orderedQuantity =>
      orderedQuantityFieldCubit.state.value?.toDouble();

  double? get deliveredQuantity =>
      deliveredQuantityFieldCubit.state.value?.toDouble();

  double? get totalPrice => totalPriceFieldCubit.state.value?.toDouble();

  double? get totalDiscount => totalDiscountFieldCubit.state.value?.toDouble();

  double? get totalVat => totalVatFieldCubit.state.value?.toDouble();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    grandTotalFieldCubit.clear();

    deliveredQuantityGrandTotalFieldCubit.clear();

    orderedQuantityFieldCubit.clear();

    deliveredQuantityFieldCubit.clear();

    totalPriceFieldCubit.clear();

    totalDiscountFieldCubit.clear();

    totalVatFieldCubit.clear();

    debugPrint('OrderItemFormManager | clear |'
        '\n grandTotal: ${grandTotalFieldCubit.state.value}'
        '\n deliveredQuantityGrandTotal: ${deliveredQuantityGrandTotalFieldCubit.state.value}'
        '\n orderedQuantity: ${orderedQuantityFieldCubit.state.value}'
        '\n deliveredQuantity: ${deliveredQuantityFieldCubit.state.value}'
        '\n totalPrice: ${totalPriceFieldCubit.state.value}'
        '\n totalDiscount: ${totalDiscountFieldCubit.state.value}'
        '\n totalVat: ${totalVatFieldCubit.state.value}');
  }

  /// ------- Get OrderItemEntity from form -------
  OrderItemEntity? getOrderItemEntity({
    String? orderItemId,
  }) {
    // Validation is only required if creating a new orderItem
    final bool isCreating = orderItemId == null;

    if (!validate(isCreating: isCreating)) return null;

    return OrderItemEntity(
      id: orderItemId,
      grandTotal: grandTotal,
      deliveredQuantityGrandTotal: deliveredQuantityGrandTotal,
      orderedQuantity: orderedQuantity,
      deliveredQuantity: deliveredQuantity,
      totalPrice: totalPrice,
      totalDiscount: totalDiscount,
      totalVat: totalVat,
      addedAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
    );
  }
}
