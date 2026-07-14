import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:cart_item/applications/data/builders/i_builder/i_cart_item_data_builder.dart';
import 'package:cart_item/applications/data/models/cart_item_form_data.dart';
import 'package:cart_item/applications/managers/cart_item_data_manager.dart';
import 'package:cart_item/applications/managers/cart_item_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:cart_item/cart_item.dart';

part 'edit_cart_item_state.dart';

class EditCartItemCubit extends Cubit<EditCartItemState> {
  EditCartItemCubit({
    required this.cartItemFormManager,
    required this.cartItemDataManager,
    required this.cartItemDataBuilder,
    required this.shopSelectionCubit,
  }) : super(const EditCartItemState());

  // ------- Field declarations -------
  final CartItemFormManager cartItemFormManager;
  final CartItemDataManager cartItemDataManager;
  final ICartItemDataBuilder cartItemDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  TextFieldCubit get quantityFieldCubit => cartItemFormManager.quantityCubit;

  TextFieldCubit get totalWeightFieldCubit =>
      cartItemFormManager.totalWeightCubit;

  TextFieldCubit get subTotalFieldCubit => cartItemFormManager.subTotalCubit;

  TextFieldCubit get totalDiscountFieldCubit =>
      cartItemFormManager.totalDiscountCubit;

  TextFieldCubit get totalVatFieldCubit => cartItemFormManager.totalVatCubit;

  TextFieldCubit get grandTotalFieldCubit =>
      cartItemFormManager.grandTotalCubit;

  TextFieldCubit get productProductIdFieldCubit =>
      cartItemFormManager.productManager.productIdCubit;

  TextFieldCubit get productProductNameFieldCubit =>
      cartItemFormManager.productManager.productNameCubit;

  TextFieldCubit get productProductImageFieldCubit =>
      cartItemFormManager.productManager.productImageCubit;

  TextFieldCubit get productBrandFieldCubit =>
      cartItemFormManager.productManager.brandCubit;

  EnumOptionCubit<ProductType> get productProductTypeNameFieldCubit =>
      cartItemFormManager.productManager.productTypeManager.nameCubit;

  TextFieldCubit get productDurationFieldCubit =>
      cartItemFormManager.productManager.durationCubit;

  TextFieldCubit get selectedUnitIdFieldCubit =>
      cartItemFormManager.selectedUnitManager.idCubit;

  TextFieldCubit get selectedUnitUnitNameFieldCubit =>
      cartItemFormManager.selectedUnitManager.unitNameCubit;

  TextFieldCubit get selectedUnitUnitPriceFieldCubit =>
      cartItemFormManager.selectedUnitManager.unitPriceCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    cartItemFormManager.clear();
    emit(const EditCartItemState());
  }

  void initialize(CartItemEntity? cartItem) {
    final bool isUpdate = cartItem?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        cartItemId: cartItem?.id,
        shopId: shopId,
      ),
    );

    if (!isUpdate || cartItem == null) return;

    quantityFieldCubit.onChanged(cartItem.quantity?.toFormattedString());

    totalWeightFieldCubit.onChanged(cartItem.totalWeight?.toFormattedString());

    subTotalFieldCubit.onChanged(cartItem.subTotal?.toFormattedString());

    totalDiscountFieldCubit
        .onChanged(cartItem.totalDiscount?.toFormattedString());

    totalVatFieldCubit.onChanged(cartItem.totalVat?.toFormattedString());

    grandTotalFieldCubit.onChanged(cartItem.grandTotal?.toFormattedString());

    productProductIdFieldCubit.onChanged(cartItem.product?.productId);

    productProductNameFieldCubit.onChanged(cartItem.product?.productName);

    productProductImageFieldCubit.onChanged(cartItem.product?.productImage);

    productBrandFieldCubit.onChanged(cartItem.product?.brand);

    productDurationFieldCubit.onChanged(cartItem.product?.duration.toString());

    selectedUnitIdFieldCubit.onChanged(cartItem.selectedUnit?.id);

    selectedUnitUnitNameFieldCubit.onChanged(cartItem.selectedUnit?.unitName);

    selectedUnitUnitPriceFieldCubit
        .onChanged(cartItem.selectedUnit?.unitPrice?.toFormattedString());
  }

  // -------- Submit CartItem Edit Form -------------
  void submitCartItemForm({String? cartItemId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        cartItemFormManager.validate(isCreating: cartItemId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('CartItem Form validation failed')));
      return;
    }

    submit(cartItemId: cartItemId);
  }

  // ----- Save / Update the CartItem Entity -------
  Future<void> submit({String? cartItemId}) async {
    final CartItemFormData? cartItemFormData =
        _buildCartItemFormData(cartItemId: cartItemId);

    if (cartItemFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid CartItem Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (cartItemId == null) {
        cartItemId = await cartItemDataManager.saveCartItemInfo(
            cartItemFormData: cartItemFormData);
      } else {
        await cartItemDataManager.updateCartItemInfo(
            cartItemFormData: cartItemFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  CartItemFormData? _buildCartItemFormData({String? cartItemId}) {
    final CartItemEntity? cartItemEntity =
        cartItemFormManager.getCartItemEntity(
      cartItemId: cartItemId ?? state.cartItemId,
    );

    return cartItemDataBuilder.buildFormData(
      cartItemEntity: cartItemEntity,
      shopId: state.shopId,
    );
  }
}
