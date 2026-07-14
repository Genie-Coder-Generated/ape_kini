import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:order_item/applications/data/builders/i_builder/i_order_item_data_builder.dart';
import 'package:order_item/applications/data/models/order_item_form_data.dart';
import 'package:order_item/applications/managers/order_item_data_manager.dart';
import 'package:order_item/applications/managers/order_item_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:order_item/order_item.dart';

part 'edit_order_item_state.dart';

class EditOrderItemCubit extends Cubit<EditOrderItemState> {
  EditOrderItemCubit({
    required this.orderItemFormManager,
    required this.orderItemDataManager,
    required this.orderItemDataBuilder,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
    required this.orderSelectionCubit,
  }) : super(const EditOrderItemState());

  // ------- Field declarations -------
  final OrderItemFormManager orderItemFormManager;
  final OrderItemDataManager orderItemDataManager;
  final IOrderItemDataBuilder orderItemDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final OrderSelectionCubit orderSelectionCubit;

  TextFieldCubit get grandTotalFieldCubit =>
      orderItemFormManager.grandTotalCubit;

  TextFieldCubit get deliveredQuantityGrandTotalFieldCubit =>
      orderItemFormManager.deliveredQuantityGrandTotalCubit;

  TextFieldCubit get orderedQuantityFieldCubit =>
      orderItemFormManager.orderedQuantityCubit;

  TextFieldCubit get deliveredQuantityFieldCubit =>
      orderItemFormManager.deliveredQuantityCubit;

  TextFieldCubit get totalPriceFieldCubit =>
      orderItemFormManager.totalPriceCubit;

  TextFieldCubit get totalDiscountFieldCubit =>
      orderItemFormManager.totalDiscountCubit;

  TextFieldCubit get totalVatFieldCubit => orderItemFormManager.totalVatCubit;

  TextFieldCubit get selectedUnitUnitNameFieldCubit =>
      orderItemFormManager.selectedUnitManager.unitNameCubit;

  TextFieldCubit get selectedUnitUnitPriceFieldCubit =>
      orderItemFormManager.selectedUnitManager.unitPriceCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    orderItemFormManager.clear();
    emit(const EditOrderItemState());
  }

  void initialize(OrderItemEntity? orderItem) {
    final bool isUpdate = orderItem?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;
    final String? orderId = orderSelectionCubit.selectedOrder?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        orderItemId: orderItem?.id,
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      ),
    );

    if (!isUpdate || orderItem == null) return;

    grandTotalFieldCubit.onChanged(orderItem.grandTotal?.toFormattedString());

    deliveredQuantityGrandTotalFieldCubit
        .onChanged(orderItem.deliveredQuantityGrandTotal?.toFormattedString());

    orderedQuantityFieldCubit
        .onChanged(orderItem.orderedQuantity?.toFormattedString());

    deliveredQuantityFieldCubit
        .onChanged(orderItem.deliveredQuantity?.toFormattedString());

    totalPriceFieldCubit.onChanged(orderItem.totalPrice?.toFormattedString());

    totalDiscountFieldCubit
        .onChanged(orderItem.totalDiscount?.toFormattedString());

    totalVatFieldCubit.onChanged(orderItem.totalVat?.toFormattedString());

    selectedUnitUnitNameFieldCubit.onChanged(orderItem.selectedUnit?.unitName);

    selectedUnitUnitPriceFieldCubit
        .onChanged(orderItem.selectedUnit?.unitPrice?.toFormattedString());
  }

  // -------- Submit OrderItem Edit Form -------------
  void submitOrderItemForm({String? orderItemId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        orderItemFormManager.validate(isCreating: orderItemId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('OrderItem Form validation failed')));
      return;
    }

    submit(orderItemId: orderItemId);
  }

  // ----- Save / Update the OrderItem Entity -------
  Future<void> submit({String? orderItemId}) async {
    final OrderItemFormData? orderItemFormData =
        _buildOrderItemFormData(orderItemId: orderItemId);

    if (orderItemFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid OrderItem Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (orderItemId == null) {
        orderItemId = await orderItemDataManager.saveOrderItemInfo(
            orderItemFormData: orderItemFormData);
      } else {
        await orderItemDataManager.updateOrderItemInfo(
            orderItemFormData: orderItemFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  OrderItemFormData? _buildOrderItemFormData({String? orderItemId}) {
    final OrderItemEntity? orderItemEntity =
        orderItemFormManager.getOrderItemEntity(
      orderItemId: orderItemId ?? state.orderItemId,
    );

    return orderItemDataBuilder.buildFormData(
      orderItemEntity: orderItemEntity,
      shopId: state.shopId,
      branchId: state.branchId,
      orderId: state.orderId,
    );
  }
}
