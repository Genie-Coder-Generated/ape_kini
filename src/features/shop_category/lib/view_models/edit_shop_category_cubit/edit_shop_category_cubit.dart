import 'package:shop_category/data/enums/business_type.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:shop_category/applications/data/builders/i_builder/i_shop_category_data_builder.dart';
import 'package:shop_category/applications/data/models/shop_category_form_data.dart';
import 'package:shop_category/applications/managers/shop_category_data_manager.dart';
import 'package:shop_category/applications/managers/shop_category_form_manager.dart';

import 'package:shop_category/applications/managers/shop_category_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:shop_category/shop_category.dart';

part 'edit_shop_category_state.dart';

class EditShopCategoryCubit extends Cubit<EditShopCategoryState> {
  EditShopCategoryCubit({
    required this.shopCategoryFormManager,
    required this.shopCategoryDataManager,
    required this.shopCategoryDataBuilder,
    required this.shopCategoryImageStateManager,
  }) : super(const EditShopCategoryState());

  // ------- Field declarations -------
  final ShopCategoryFormManager shopCategoryFormManager;
  final ShopCategoryDataManager shopCategoryDataManager;
  final IShopCategoryDataBuilder shopCategoryDataBuilder;

  final ShopCategoryImageStateManager shopCategoryImageStateManager;

  ImageFieldCubit get imgUrlFieldCubit => shopCategoryFormManager.imgUrlCubit;

  TextFieldCubit get nameFieldCubit => shopCategoryFormManager.nameCubit;

  EnumOptionCubit<BusinessType> get businessTypeNameFieldCubit =>
      shopCategoryFormManager.businessTypeManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    shopCategoryFormManager.clear();
    emit(const EditShopCategoryState());
  }

  void initialize(ShopCategoryEntity? shopCategory) {
    final bool isUpdate = shopCategory?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        shopCategoryId: shopCategory?.id,
      ),
    );

    if (!isUpdate || shopCategory == null) return;

    nameFieldCubit.onChanged(shopCategory.name);
  }

  // -------- Submit ShopCategory Edit Form -------------
  void submitShopCategoryForm({String? shopCategoryId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        shopCategoryFormManager.validate(isCreating: shopCategoryId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('ShopCategory Form validation failed')));
      return;
    }

    submit(shopCategoryId: shopCategoryId);
  }

  // ----- Save / Update the ShopCategory Entity -------
  Future<void> submit({String? shopCategoryId}) async {
    final ShopCategoryFormData? shopCategoryFormData =
        _buildShopCategoryFormData(shopCategoryId: shopCategoryId);

    if (shopCategoryFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid ShopCategory Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (shopCategoryId == null) {
        shopCategoryId = await shopCategoryDataManager.saveShopCategoryInfo(
            shopCategoryFormData: shopCategoryFormData);
      } else {
        await shopCategoryDataManager.updateShopCategoryInfo(
            shopCategoryFormData: shopCategoryFormData);
      }

      await shopCategoryImageStateManager.uploadImage(
        shopCategoryId: shopCategoryId,
        pickedFile: shopCategoryFormManager.imgUrlPickedFile,
        cubit: imgUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ShopCategoryFormData? _buildShopCategoryFormData({String? shopCategoryId}) {
    final ShopCategoryEntity? shopCategoryEntity =
        shopCategoryFormManager.getShopCategoryEntity(
      shopCategoryId: shopCategoryId ?? state.shopCategoryId,
    );

    return shopCategoryDataBuilder.buildFormData(
      shopCategoryEntity: shopCategoryEntity,
    );
  }
}
