import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:product_sub_category/applications/data/builders/i_builder/i_product_sub_category_data_builder.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_form_data.dart';
import 'package:product_sub_category/applications/managers/product_sub_category_data_manager.dart';
import 'package:product_sub_category/applications/managers/product_sub_category_form_manager.dart';

import 'package:product_sub_category/applications/managers/product_sub_category_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:product_sub_category/product_sub_category.dart';

part 'edit_product_sub_category_state.dart';

class EditProductSubCategoryCubit extends Cubit<EditProductSubCategoryState> {
  EditProductSubCategoryCubit({
    required this.productSubCategoryFormManager,
    required this.productSubCategoryDataManager,
    required this.productSubCategoryDataBuilder,
    required this.productSubCategoryImageStateManager,
    required this.shopCategorySelectionCubit,
    required this.productCategorySelectionCubit,
  }) : super(const EditProductSubCategoryState());

  // ------- Field declarations -------
  final ProductSubCategoryFormManager productSubCategoryFormManager;
  final ProductSubCategoryDataManager productSubCategoryDataManager;
  final IProductSubCategoryDataBuilder productSubCategoryDataBuilder;

  final ProductSubCategoryImageStateManager productSubCategoryImageStateManager;

  final ShopCategorySelectionCubit shopCategorySelectionCubit;

  final ProductCategorySelectionCubit productCategorySelectionCubit;

  ImageFieldCubit get imageFieldCubit =>
      productSubCategoryFormManager.imageCubit;

  TextFieldCubit get nameFieldCubit => productSubCategoryFormManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    productSubCategoryFormManager.clear();
    emit(const EditProductSubCategoryState());
  }

  void initialize(ProductSubCategoryEntity? productSubCategory) {
    final bool isUpdate = productSubCategory?.id != null;
    final String? shopCategoryId =
        shopCategorySelectionCubit.selectedShopCategory?.id;
    final String? productCategoryId =
        productCategorySelectionCubit.selectedProductCategory?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        productSubCategoryId: productSubCategory?.id,
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      ),
    );

    if (!isUpdate || productSubCategory == null) return;

    nameFieldCubit.onChanged(productSubCategory.name);
  }

  // -------- Submit ProductSubCategory Edit Form -------------
  void submitProductSubCategoryForm({String? productSubCategoryId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        productSubCategoryFormManager.validate(
            isCreating: productSubCategoryId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'ProductSubCategory Form validation failed')));
      return;
    }

    submit(productSubCategoryId: productSubCategoryId);
  }

  // ----- Save / Update the ProductSubCategory Entity -------
  Future<void> submit({String? productSubCategoryId}) async {
    final ProductSubCategoryFormData? productSubCategoryFormData =
        _buildProductSubCategoryFormData(
            productSubCategoryId: productSubCategoryId);

    if (productSubCategoryFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid ProductSubCategory Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (productSubCategoryId == null) {
        productSubCategoryId =
            await productSubCategoryDataManager.saveProductSubCategoryInfo(
                productSubCategoryFormData: productSubCategoryFormData);
      } else {
        await productSubCategoryDataManager.updateProductSubCategoryInfo(
            productSubCategoryFormData: productSubCategoryFormData);
      }

      await productSubCategoryImageStateManager.uploadImage(
        productSubCategoryId: productSubCategoryId,
        shopCategoryId: state.shopCategoryId,
        productCategoryId: state.productCategoryId,
        pickedFile: productSubCategoryFormManager.imagePickedFile,
        cubit: imageFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ProductSubCategoryFormData? _buildProductSubCategoryFormData(
      {String? productSubCategoryId}) {
    final ProductSubCategoryEntity? productSubCategoryEntity =
        productSubCategoryFormManager.getProductSubCategoryEntity(
      productSubCategoryId: productSubCategoryId ?? state.productSubCategoryId,
    );

    return productSubCategoryDataBuilder.buildFormData(
      productSubCategoryEntity: productSubCategoryEntity,
      shopCategoryId: state.shopCategoryId,
      productCategoryId: state.productCategoryId,
    );
  }
}
