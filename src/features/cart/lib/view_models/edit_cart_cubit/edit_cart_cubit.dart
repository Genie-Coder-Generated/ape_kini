import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:cart/applications/data/builders/i_builder/i_cart_data_builder.dart';
import 'package:cart/applications/data/models/cart_form_data.dart';
import 'package:cart/applications/managers/cart_data_manager.dart';
import 'package:cart/applications/managers/cart_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:cart/cart.dart';

part 'edit_cart_state.dart';

class EditCartCubit extends Cubit<EditCartState> {
  EditCartCubit({
    required this.cartFormManager,
    required this.cartDataManager,
    required this.cartDataBuilder,
  }) : super(const EditCartState());

  // ------- Field declarations -------
  final CartFormManager cartFormManager;
  final CartDataManager cartDataManager;
  final ICartDataBuilder cartDataBuilder;

  TextFieldCubit get grandTotalFieldCubit => cartFormManager.grandTotalCubit;

  TextFieldCubit get subTotalFieldCubit => cartFormManager.subTotalCubit;

  TextFieldCubit get discountTotalFieldCubit =>
      cartFormManager.discountTotalCubit;

  TextFieldCubit get vatTotalFieldCubit => cartFormManager.vatTotalCubit;

  TextFieldCubit get deliveryChargeFieldCubit =>
      cartFormManager.deliveryChargeCubit;

  TextFieldCubit get shopIdFieldCubit => cartFormManager.shopManager.idCubit;

  TextFieldCubit get shopNameFieldCubit =>
      cartFormManager.shopManager.nameCubit;

  TextFieldCubit get shopImgUrlFieldCubit =>
      cartFormManager.shopManager.imgUrlCubit;

  TextFieldCubit get customerIdFieldCubit =>
      cartFormManager.customerManager.idCubit;

  TextFieldCubit get customerNameFieldCubit =>
      cartFormManager.customerManager.nameCubit;

  TextFieldCubit get customerImgUrlFieldCubit =>
      cartFormManager.customerManager.imgUrlCubit;

  TextFieldCubit get deliveryAddressIdFieldCubit =>
      cartFormManager.deliveryAddressManager.idCubit;

  TextFieldCubit get deliveryAddressLabelFieldCubit =>
      cartFormManager.deliveryAddressManager.labelCubit;

  TextFieldCubit get deliveryAddressStreetFieldCubit =>
      cartFormManager.deliveryAddressManager.streetCubit;

  TextFieldCubit get deliveryAddressCityFieldCubit =>
      cartFormManager.deliveryAddressManager.cityCubit;

  TextFieldCubit get deliveryAddressStateFieldCubit =>
      cartFormManager.deliveryAddressManager.stateCubit;

  TextFieldCubit get deliveryAddressAreaFieldCubit =>
      cartFormManager.deliveryAddressManager.areaCubit;

  TextFieldCubit get deliveryAddressPostalCodeFieldCubit =>
      cartFormManager.deliveryAddressManager.postalCodeCubit;

  TextFieldCubit get deliveryAddressCountryFieldCubit =>
      cartFormManager.deliveryAddressManager.countryCubit;

  TextFieldCubit get deliveryAddressLatitudeFieldCubit =>
      cartFormManager.deliveryAddressManager.latitudeCubit;

  TextFieldCubit get deliveryAddressLongitudeFieldCubit =>
      cartFormManager.deliveryAddressManager.longitudeCubit;

  EnumOptionCubit<PaymentMethod> get paymentMethodNameFieldCubit =>
      cartFormManager.paymentMethodManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    cartFormManager.clear();
    emit(const EditCartState());
  }

  void initialize(CartEntity? cart) {
    final bool isUpdate = cart?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        cartId: cart?.id,
      ),
    );

    if (!isUpdate || cart == null) return;

    grandTotalFieldCubit.onChanged(cart.grandTotal?.toFormattedString());

    subTotalFieldCubit.onChanged(cart.subTotal?.toFormattedString());

    discountTotalFieldCubit.onChanged(cart.discountTotal?.toFormattedString());

    vatTotalFieldCubit.onChanged(cart.vatTotal?.toFormattedString());

    deliveryChargeFieldCubit
        .onChanged(cart.deliveryCharge?.toFormattedString());

    shopIdFieldCubit.onChanged(cart.shop?.id);

    shopNameFieldCubit.onChanged(cart.shop?.name);

    shopImgUrlFieldCubit.onChanged(cart.shop?.imgUrl);

    customerIdFieldCubit.onChanged(cart.customer?.id);

    customerNameFieldCubit.onChanged(cart.customer?.name);

    customerImgUrlFieldCubit.onChanged(cart.customer?.imgUrl);

    deliveryAddressIdFieldCubit.onChanged(cart.deliveryAddress?.id);

    deliveryAddressLabelFieldCubit.onChanged(cart.deliveryAddress?.label);

    deliveryAddressStreetFieldCubit.onChanged(cart.deliveryAddress?.street);

    deliveryAddressCityFieldCubit.onChanged(cart.deliveryAddress?.city);

    deliveryAddressStateFieldCubit.onChanged(cart.deliveryAddress?.state);

    deliveryAddressAreaFieldCubit.onChanged(cart.deliveryAddress?.area);

    deliveryAddressPostalCodeFieldCubit
        .onChanged(cart.deliveryAddress?.postalCode);

    deliveryAddressCountryFieldCubit.onChanged(cart.deliveryAddress?.country);

    deliveryAddressLatitudeFieldCubit
        .onChanged(cart.deliveryAddress?.latitude?.toFormattedString());

    deliveryAddressLongitudeFieldCubit
        .onChanged(cart.deliveryAddress?.longitude?.toFormattedString());
  }

  // -------- Submit Cart Edit Form -------------
  void submitCartForm({String? cartId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        cartFormManager.validate(isCreating: cartId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Cart Form validation failed')));
      return;
    }

    submit(cartId: cartId);
  }

  // ----- Save / Update the Cart Entity -------
  Future<void> submit({String? cartId}) async {
    final CartFormData? cartFormData = _buildCartFormData(cartId: cartId);

    if (cartFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Cart Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (cartId == null) {
        cartId = await cartDataManager.saveCartInfo(cartFormData: cartFormData);
      } else {
        await cartDataManager.updateCartInfo(cartFormData: cartFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  CartFormData? _buildCartFormData({String? cartId}) {
    final CartEntity? cartEntity = cartFormManager.getCartEntity(
      cartId: cartId ?? state.cartId,
    );

    return cartDataBuilder.buildFormData(
      cartEntity: cartEntity,
    );
  }
}
