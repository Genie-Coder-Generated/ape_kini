import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:cart/domain/entities/cart_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

import 'package:data_parser/data_parser.dart';

class CartFormManager {
  CartFormManager({
    required this.grandTotalFieldCubit,
    required this.subTotalFieldCubit,
    required this.discountTotalFieldCubit,
    required this.vatTotalFieldCubit,
    required this.deliveryChargeFieldCubit,
    required this.paymentMethodFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit grandTotalFieldCubit;

  final TextFieldCubit subTotalFieldCubit;

  final TextFieldCubit discountTotalFieldCubit;

  final TextFieldCubit vatTotalFieldCubit;

  final TextFieldCubit deliveryChargeFieldCubit;

  final EnumOptionCubit<PaymentMethod> paymentMethodFieldCubit;

  // ------- Getters -------

  TextFieldCubit get grandTotalCubit => grandTotalFieldCubit;

  TextFieldCubit get subTotalCubit => subTotalFieldCubit;

  TextFieldCubit get discountTotalCubit => discountTotalFieldCubit;

  TextFieldCubit get vatTotalCubit => vatTotalFieldCubit;

  TextFieldCubit get deliveryChargeCubit => deliveryChargeFieldCubit;

  EnumOptionCubit<PaymentMethod> get paymentMethodCubit =>
      paymentMethodFieldCubit;

  // ------- Value getters -------

  double? get grandTotal => grandTotalFieldCubit.state.value?.toDouble();

  double? get subTotal => subTotalFieldCubit.state.value?.toDouble();

  double? get discountTotal => discountTotalFieldCubit.state.value?.toDouble();

  double? get vatTotal => vatTotalFieldCubit.state.value?.toDouble();

  double? get deliveryCharge =>
      deliveryChargeFieldCubit.state.value?.toDouble();

  PaymentMethod? get paymentMethod =>
      paymentMethodFieldCubit.state.selectedOption?.type;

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

    subTotalFieldCubit.clear();

    discountTotalFieldCubit.clear();

    vatTotalFieldCubit.clear();

    deliveryChargeFieldCubit.clear();

    paymentMethodFieldCubit.unSelectOption();

    debugPrint('CartFormManager | clear |'
        '\n grandTotal: ${grandTotalFieldCubit.state.value}'
        '\n subTotal: ${subTotalFieldCubit.state.value}'
        '\n discountTotal: ${discountTotalFieldCubit.state.value}'
        '\n vatTotal: ${vatTotalFieldCubit.state.value}'
        '\n deliveryCharge: ${deliveryChargeFieldCubit.state.value}'
        '\n paymentMethod: ${paymentMethodFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get CartEntity from form -------
  CartEntity? getCartEntity({
    String? cartId,
  }) {
    // Validation is only required if creating a new cart
    final bool isCreating = cartId == null;

    if (!validate(isCreating: isCreating)) return null;

    return CartEntity(
      id: cartId,
      grandTotal: grandTotal,
      subTotal: subTotal,
      discountTotal: discountTotal,
      vatTotal: vatTotal,
      deliveryCharge: deliveryCharge,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      paymentMethod: paymentMethod,
    );
  }
}
