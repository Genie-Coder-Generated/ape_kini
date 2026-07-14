import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:order/data/enums/order_type.dart';

import 'package:order/data/enums/order_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:order/applications/data/builders/i_builder/i_order_data_builder.dart';
import 'package:order/applications/data/models/order_form_data.dart';
import 'package:order/applications/managers/order_data_manager.dart';
import 'package:order/applications/managers/order_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:order/order.dart';

import 'package:delivery_address/view_models/delivery_address_selection_cubit/delivery_address_selection_cubit.dart';
import 'package:delivery_address/extensions/delivery_address_selection_extension.dart';

part 'edit_order_state.dart';

class EditOrderCubit extends Cubit<EditOrderState> {
  EditOrderCubit({
    required this.orderFormManager,
    required this.orderDataManager,
    required this.orderDataBuilder,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
    required this.deliveryAddressSelectionCubit,
  }) : super(const EditOrderState());

  // ------- Field declarations -------
  final OrderFormManager orderFormManager;
  final OrderDataManager orderDataManager;
  final IOrderDataBuilder orderDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final DeliveryAddressSelectionCubit deliveryAddressSelectionCubit;

  TextFieldCubit get grandTotalFieldCubit => orderFormManager.grandTotalCubit;

  TextFieldCubit get deliveryNoteFieldCubit =>
      orderFormManager.deliveryNoteCubit;

  TextFieldCubit get deliveryPhoneFieldCubit =>
      orderFormManager.deliveryPhoneCubit;

  TextFieldCubit get subTotalFieldCubit => orderFormManager.subTotalCubit;

  TextFieldCubit get totalDiscountFieldCubit =>
      orderFormManager.totalDiscountCubit;

  TextFieldCubit get totalVatFieldCubit => orderFormManager.totalVatCubit;

  TextFieldCubit get deliveryChargeFieldCubit =>
      orderFormManager.deliveryChargeCubit;

  TextFieldCubit get paidAmountFieldCubit => orderFormManager.paidAmountCubit;

  TextFieldCubit get dueAmountFieldCubit => orderFormManager.dueAmountCubit;

  TextFieldCubit get customerIdFieldCubit =>
      orderFormManager.customerManager.idCubit;

  TextFieldCubit get customerNameFieldCubit =>
      orderFormManager.customerManager.nameCubit;

  ImageFieldCubit get customerImgUrlFieldCubit =>
      orderFormManager.customerManager.imgUrlCubit;

  TextFieldCubit get deliveryAddressStreetFieldCubit =>
      orderFormManager.deliveryAddressManager.streetCubit;

  TextFieldCubit get deliveryAddressCityFieldCubit =>
      orderFormManager.deliveryAddressManager.cityCubit;

  TextFieldCubit get deliveryAddressAreaFieldCubit =>
      orderFormManager.deliveryAddressManager.areaCubit;

  EnumOptionCubit<PaymentMethod> get paymentMethodNameFieldCubit =>
      orderFormManager.paymentMethodManager.nameCubit;

  EnumOptionCubit<PaymentStatus> get paymentStatusNameFieldCubit =>
      orderFormManager.paymentStatusManager.nameCubit;

  EnumOptionCubit<OrderType> get orderTypeNameFieldCubit =>
      orderFormManager.orderTypeManager.nameCubit;

  EnumOptionCubit<OrderStatus> get orderStatusNameFieldCubit =>
      orderFormManager.orderStatusManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    orderFormManager.clear();
    emit(const EditOrderState());
  }

  void initialize(OrderEntity? order) {
    final bool isUpdate = order?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        orderId: order?.id,
        shopId: shopId,
        branchId: branchId,
      ),
    );

    if (!isUpdate || order == null) return;

    grandTotalFieldCubit.onChanged(order.grandTotal?.toFormattedString());

    deliveryNoteFieldCubit.onChanged(order.deliveryNote);

    deliveryPhoneFieldCubit.onChanged(order.deliveryPhone);

    subTotalFieldCubit.onChanged(order.subTotal?.toFormattedString());

    totalDiscountFieldCubit.onChanged(order.totalDiscount?.toFormattedString());

    totalVatFieldCubit.onChanged(order.totalVat?.toFormattedString());

    deliveryChargeFieldCubit
        .onChanged(order.deliveryCharge?.toFormattedString());

    paidAmountFieldCubit.onChanged(order.paidAmount?.toFormattedString());

    dueAmountFieldCubit.onChanged(order.dueAmount?.toFormattedString());

    customerIdFieldCubit.onChanged(order.customer?.id);

    customerNameFieldCubit.onChanged(order.customer?.name);

    deliveryAddressStreetFieldCubit.onChanged(order.deliveryAddress?.street);

    deliveryAddressCityFieldCubit.onChanged(order.deliveryAddress?.city);

    deliveryAddressAreaFieldCubit.onChanged(order.deliveryAddress?.area);
  }

  // -------- Submit Order Edit Form -------------
  void submitOrderForm({String? orderId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        orderFormManager.validate(isCreating: orderId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Order Form validation failed')));
      return;
    }

    submit(orderId: orderId);
  }

  // ----- Save / Update the Order Entity -------
  Future<void> submit({String? orderId}) async {
    final OrderFormData? orderFormData = _buildOrderFormData(orderId: orderId);

    if (orderFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Order Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (orderId == null) {
        orderId =
            await orderDataManager.saveOrderInfo(orderFormData: orderFormData);
      } else {
        await orderDataManager.updateOrderInfo(orderFormData: orderFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  OrderFormData? _buildOrderFormData({String? orderId}) {
    final OrderEntity? orderEntity = orderFormManager.getOrderEntity(
      orderId: orderId ?? state.orderId,
      deliveryAddress: deliveryAddressSelectionCubit.selectedDeliveryAddress,
    );

    return orderDataBuilder.buildFormData(
      orderEntity: orderEntity,
      shopId: state.shopId,
      branchId: state.branchId,
    );
  }
}
