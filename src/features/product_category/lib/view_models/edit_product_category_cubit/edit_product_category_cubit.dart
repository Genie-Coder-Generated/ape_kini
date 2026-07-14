import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:product_category/applications/data/builders/i_builder/i_product_category_data_builder.dart';
import 'package:product_category/applications/data/models/product_category_form_data.dart';
import 'package:product_category/applications/managers/product_category_data_manager.dart';
import 'package:product_category/applications/managers/product_category_form_manager.dart';

import 'package:product_category/applications/managers/product_category_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:product_category/product_category.dart';

part 'edit_product_category_state.dart';

class EditProductCategoryCubit extends Cubit<EditProductCategoryState> {
  EditProductCategoryCubit({
    required this.productCategoryFormManager,
    required this.productCategoryDataManager,
    required this.productCategoryDataBuilder,
    required this.productCategoryImageStateManager,
    required this.shopCategorySelectionCubit,
  }) : super(const EditProductCategoryState());

  // ------- Field declarations -------
  final ProductCategoryFormManager productCategoryFormManager;
  final ProductCategoryDataManager productCategoryDataManager;
  final IProductCategoryDataBuilder productCategoryDataBuilder;

  final ProductCategoryImageStateManager productCategoryImageStateManager;

  final ShopCategorySelectionCubit shopCategorySelectionCubit;

  ImageFieldCubit get imageFieldCubit => productCategoryFormManager.imageCubit;

  TextFieldCubit get nameFieldCubit => productCategoryFormManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    productCategoryFormManager.clear();
    emit(const EditProductCategoryState());
  }

  void initialize(ProductCategoryEntity? productCategory) {
    final bool isUpdate = productCategory?.id != null;
    final String? shopCategoryId =
        shopCategorySelectionCubit.selectedShopCategory?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        productCategoryId: productCategory?.id,
        shopCategoryId: shopCategoryId,
      ),
    );

    if (!isUpdate || productCategory == null) return;

    nameFieldCubit.onChanged(productCategory.name);
  }

  // -------- Submit ProductCategory Edit Form -------------
  void submitProductCategoryForm({String? productCategoryId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        productCategoryFormManager.validate(
            isCreating: productCategoryId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'ProductCategory Form validation failed')));
      return;
    }

    submit(productCategoryId: productCategoryId);
  }

  // ----- Save / Update the ProductCategory Entity -------
  Future<void> submit({String? productCategoryId}) async {
    final ProductCategoryFormData? productCategoryFormData =
        _buildProductCategoryFormData(productCategoryId: productCategoryId);

    if (productCategoryFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid ProductCategory Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (productCategoryId == null) {
        productCategoryId =
            await productCategoryDataManager.saveProductCategoryInfo(
                productCategoryFormData: productCategoryFormData);
      } else {
        await productCategoryDataManager.updateProductCategoryInfo(
            productCategoryFormData: productCategoryFormData);
      }

      await productCategoryImageStateManager.uploadImage(
        productCategoryId: productCategoryId,
        shopCategoryId: state.shopCategoryId,
        pickedFile: productCategoryFormManager.imagePickedFile,
        cubit: imageFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ProductCategoryFormData? _buildProductCategoryFormData(
      {String? productCategoryId}) {
    final ProductCategoryEntity? productCategoryEntity =
        productCategoryFormManager.getProductCategoryEntity(
      productCategoryId: productCategoryId ?? state.productCategoryId,
    );

    return productCategoryDataBuilder.buildFormData(
      productCategoryEntity: productCategoryEntity,
      shopCategoryId: state.shopCategoryId,
    );
  }
}
