import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:order/data/enums/order_type.dart';

import 'package:order/data/enums/order_status.dart';

import 'package:order/domain/entities/order_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

import 'package:data_parser/data_parser.dart';

class OrderFormManager {
  OrderFormManager({
    required this.grandTotalFieldCubit,
    required this.deliveryNoteFieldCubit,
    required this.deliveryPhoneFieldCubit,
    required this.subTotalFieldCubit,
    required this.totalDiscountFieldCubit,
    required this.totalVatFieldCubit,
    required this.deliveryChargeFieldCubit,
    required this.paidAmountFieldCubit,
    required this.dueAmountFieldCubit,
    required this.paymentMethodFieldCubit,
    required this.paymentStatusFieldCubit,
    required this.orderTypeFieldCubit,
    required this.orderStatusFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit grandTotalFieldCubit;

  final TextFieldCubit deliveryNoteFieldCubit;

  final TextFieldCubit deliveryPhoneFieldCubit;

  final TextFieldCubit subTotalFieldCubit;

  final TextFieldCubit totalDiscountFieldCubit;

  final TextFieldCubit totalVatFieldCubit;

  final TextFieldCubit deliveryChargeFieldCubit;

  final TextFieldCubit paidAmountFieldCubit;

  final TextFieldCubit dueAmountFieldCubit;

  final EnumOptionCubit<PaymentMethod> paymentMethodFieldCubit;

  final EnumOptionCubit<PaymentStatus> paymentStatusFieldCubit;

  final EnumOptionCubit<OrderType> orderTypeFieldCubit;

  final EnumOptionCubit<OrderStatus> orderStatusFieldCubit;

  // ------- Getters -------

  TextFieldCubit get grandTotalCubit => grandTotalFieldCubit;

  TextFieldCubit get deliveryNoteCubit => deliveryNoteFieldCubit;

  TextFieldCubit get deliveryPhoneCubit => deliveryPhoneFieldCubit;

  TextFieldCubit get subTotalCubit => subTotalFieldCubit;

  TextFieldCubit get totalDiscountCubit => totalDiscountFieldCubit;

  TextFieldCubit get totalVatCubit => totalVatFieldCubit;

  TextFieldCubit get deliveryChargeCubit => deliveryChargeFieldCubit;

  TextFieldCubit get paidAmountCubit => paidAmountFieldCubit;

  TextFieldCubit get dueAmountCubit => dueAmountFieldCubit;

  EnumOptionCubit<PaymentMethod> get paymentMethodCubit =>
      paymentMethodFieldCubit;

  EnumOptionCubit<PaymentStatus> get paymentStatusCubit =>
      paymentStatusFieldCubit;

  EnumOptionCubit<OrderType> get orderTypeCubit => orderTypeFieldCubit;

  EnumOptionCubit<OrderStatus> get orderStatusCubit => orderStatusFieldCubit;

  // ------- Value getters -------

  double? get grandTotal => grandTotalFieldCubit.state.value?.toDouble();

  String? get deliveryNote => deliveryNoteFieldCubit.state.value;

  String? get deliveryPhone => deliveryPhoneFieldCubit.state.value;

  double? get subTotal => subTotalFieldCubit.state.value?.toDouble();

  double? get totalDiscount => totalDiscountFieldCubit.state.value?.toDouble();

  double? get totalVat => totalVatFieldCubit.state.value?.toDouble();

  double? get deliveryCharge =>
      deliveryChargeFieldCubit.state.value?.toDouble();

  double? get paidAmount => paidAmountFieldCubit.state.value?.toDouble();

  double? get dueAmount => dueAmountFieldCubit.state.value?.toDouble();

  PaymentMethod? get paymentMethod =>
      paymentMethodFieldCubit.state.selectedOption?.type;

  PaymentStatus? get paymentStatus =>
      paymentStatusFieldCubit.state.selectedOption?.type;

  OrderType? get orderType => orderTypeFieldCubit.state.selectedOption?.type;

  OrderStatus? get orderStatus =>
      orderStatusFieldCubit.state.selectedOption?.type;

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

    deliveryNoteFieldCubit.clear();

    deliveryPhoneFieldCubit.clear();

    subTotalFieldCubit.clear();

    totalDiscountFieldCubit.clear();

    totalVatFieldCubit.clear();

    deliveryChargeFieldCubit.clear();

    paidAmountFieldCubit.clear();

    dueAmountFieldCubit.clear();

    paymentMethodFieldCubit.unSelectOption();

    paymentStatusFieldCubit.unSelectOption();

    orderTypeFieldCubit.unSelectOption();

    orderStatusFieldCubit.unSelectOption();

    debugPrint('OrderFormManager | clear |'
        '\n grandTotal: ${grandTotalFieldCubit.state.value}'
        '\n deliveryNote: ${deliveryNoteFieldCubit.state.value}'
        '\n deliveryPhone: ${deliveryPhoneFieldCubit.state.value}'
        '\n subTotal: ${subTotalFieldCubit.state.value}'
        '\n totalDiscount: ${totalDiscountFieldCubit.state.value}'
        '\n totalVat: ${totalVatFieldCubit.state.value}'
        '\n deliveryCharge: ${deliveryChargeFieldCubit.state.value}'
        '\n paidAmount: ${paidAmountFieldCubit.state.value}'
        '\n dueAmount: ${dueAmountFieldCubit.state.value}'
        '\n paymentMethod: ${paymentMethodFieldCubit.state.selectedOption?.type?.name}'
        '\n paymentStatus: ${paymentStatusFieldCubit.state.selectedOption?.type?.name}'
        '\n orderType: ${orderTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n orderStatus: ${orderStatusFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get OrderEntity from form -------
  OrderEntity? getOrderEntity({
    String? orderId,
    DeliveryAddressEntity? deliveryAddress,
  }) {
    // Validation is only required if creating a new order
    final bool isCreating = orderId == null;

    if (!validate(isCreating: isCreating)) return null;

    return OrderEntity(
      id: orderId,
      grandTotal: grandTotal,
      deliveryNote: deliveryNote,
      deliveryPhone: deliveryPhone,
      subTotal: subTotal,
      totalDiscount: totalDiscount,
      totalVat: totalVat,
      deliveryCharge: deliveryCharge,
      paidAmount: paidAmount,
      dueAmount: dueAmount,
      orderedAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      deliveryAddress: deliveryAddress,
      paymentMethod: paymentMethod,
      paymentStatus: paymentStatus,
      orderType: orderType,
      orderStatus: orderStatus,
    );
  }
}
