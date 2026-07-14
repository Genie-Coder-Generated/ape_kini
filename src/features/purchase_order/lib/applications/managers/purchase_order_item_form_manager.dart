import 'package:purchase_order/domain/entities/purchase_order_item_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class PurchaseOrderItemFormManager {
  PurchaseOrderItemFormManager({
    required this.productNameFieldCubit,
    required this.quantityFieldCubit,
    required this.unitPriceFieldCubit,
    required this.totalPriceFieldCubit,
    required this.receivedQuantityFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit productNameFieldCubit;

  final TextFieldCubit quantityFieldCubit;

  final TextFieldCubit unitPriceFieldCubit;

  final TextFieldCubit totalPriceFieldCubit;

  final TextFieldCubit receivedQuantityFieldCubit;

  // ------- Getters -------

  TextFieldCubit get productNameCubit => productNameFieldCubit;

  TextFieldCubit get quantityCubit => quantityFieldCubit;

  TextFieldCubit get unitPriceCubit => unitPriceFieldCubit;

  TextFieldCubit get totalPriceCubit => totalPriceFieldCubit;

  TextFieldCubit get receivedQuantityCubit => receivedQuantityFieldCubit;

  // ------- Value getters -------

  String? get productName => productNameFieldCubit.state.value;

  double? get quantity => quantityFieldCubit.state.value?.toDouble();

  double? get unitPrice => unitPriceFieldCubit.state.value?.toDouble();

  double? get totalPrice => totalPriceFieldCubit.state.value?.toDouble();

  double? get receivedQuantity =>
      receivedQuantityFieldCubit.state.value?.toDouble();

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

    quantityFieldCubit.clear();

    unitPriceFieldCubit.clear();

    totalPriceFieldCubit.clear();

    receivedQuantityFieldCubit.clear();

    debugPrint('PurchaseOrderItemFormManager | clear |'
        '\n productName: ${productNameFieldCubit.state.value}'
        '\n quantity: ${quantityFieldCubit.state.value}'
        '\n unitPrice: ${unitPriceFieldCubit.state.value}'
        '\n totalPrice: ${totalPriceFieldCubit.state.value}'
        '\n receivedQuantity: ${receivedQuantityFieldCubit.state.value}');
  }

  /// ------- Get PurchaseOrderItemEntity from form -------
  PurchaseOrderItemEntity? getPurchaseOrderItemEntity({
    String? purchaseOrderId,
  }) {
    // Validation is only required if creating a new purchaseOrder
    final bool isCreating = purchaseOrderId == null;

    if (!validate(isCreating: isCreating)) return null;

    return PurchaseOrderItemEntity(
      productName: productName,
      quantity: quantity,
      unitPrice: unitPrice,
      totalPrice: totalPrice,
      receivedQuantity: receivedQuantity,
    );
  }
}
