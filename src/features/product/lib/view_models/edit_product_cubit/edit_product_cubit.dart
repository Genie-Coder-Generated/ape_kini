import 'package:product/data/enums/product_type.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:product/applications/data/builders/i_builder/i_product_data_builder.dart';
import 'package:product/applications/data/models/product_form_data.dart';
import 'package:product/applications/managers/product_data_manager.dart';
import 'package:product/applications/managers/product_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:product/applications/managers/product_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:product/product.dart';

import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';
import 'package:product_category/view_models/product_category_selection_cubit/product_category_selection_cubit.dart';
import 'package:unit/view_models/unit_selection_cubit/unit_selection_cubit.dart';
import 'package:shop_category/extensions/shop_category_selection_extension.dart';
import 'package:product_category/extensions/product_category_selection_extension.dart';
import 'package:unit/extensions/unit_selection_extension.dart';

part 'edit_product_state.dart';

class EditProductCubit extends Cubit<EditProductState> {
  EditProductCubit({
    required this.productFormManager,
    required this.productDataManager,
    required this.productDataBuilder,
    required this.productImageStateManager,
    required this.shopSelectionCubit,
    required this.shopCategorySelectionCubit,
    required this.productCategorySelectionCubit,
    required this.durationUnitSelectionCubit,
  }) : super(const EditProductState());

  // ------- Field declarations -------
  final ProductFormManager productFormManager;
  final ProductDataManager productDataManager;
  final IProductDataBuilder productDataBuilder;

  final ProductImageStateManager productImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  final ShopCategorySelectionCubit shopCategorySelectionCubit;
  final ProductCategorySelectionCubit productCategorySelectionCubit;
  final UnitSelectionCubit durationUnitSelectionCubit;

  ImageFieldCubit get imgUrlFieldCubit => productFormManager.imgUrlCubit;

  TextFieldCubit get nameFieldCubit => productFormManager.nameCubit;

  TextFieldCubit get barCodeFieldCubit => productFormManager.barCodeCubit;

  TextFieldCubit get brandFieldCubit => productFormManager.brandCubit;

  TextFieldCubit get vatFieldCubit => productFormManager.vatCubit;

  TextFieldCubit get durationFieldCubit => productFormManager.durationCubit;

  TextFieldCubit get ratingCountFieldCubit =>
      productFormManager.ratingCountCubit;

  TextFieldCubit get ratingFieldCubit => productFormManager.ratingCubit;

  SwitchCubit get isActiveSwitchCubit => productFormManager.isActiveCubit;

  SwitchCubit get isFeaturedSwitchCubit => productFormManager.isFeaturedCubit;

  TextFieldCubit get shopCategoryIdFieldCubit =>
      productFormManager.shopCategoryManager.idCubit;

  TextFieldCubit get shopCategoryNameFieldCubit =>
      productFormManager.shopCategoryManager.nameCubit;

  TextFieldCubit get shopCategoryImageFieldCubit =>
      productFormManager.shopCategoryManager.imageCubit;

  TextFieldCubit get productCategoryIdFieldCubit =>
      productFormManager.productCategoryManager.idCubit;

  TextFieldCubit get productCategoryNameFieldCubit =>
      productFormManager.productCategoryManager.nameCubit;

  TextFieldCubit get productCategoryImageFieldCubit =>
      productFormManager.productCategoryManager.imageCubit;

  TextFieldCubit get durationUnitUnitIdFieldCubit =>
      productFormManager.durationUnitManager.unitIdCubit;

  TextFieldCubit get durationUnitUnitNameFieldCubit =>
      productFormManager.durationUnitManager.unitNameCubit;

  TextFieldCubit get durationUnitShortNameFieldCubit =>
      productFormManager.durationUnitManager.shortNameCubit;

  TextFieldCubit get durationUnitConversionFactorFieldCubit =>
      productFormManager.durationUnitManager.conversionFactorCubit;

  TextFieldCubit get sellingUnitIdFieldCubit =>
      productFormManager.sellingUnitManager.idCubit;

  TextFieldCubit get sellingUnitUnitPriceFieldCubit =>
      productFormManager.sellingUnitManager.unitPriceCubit;

  SwitchCubit get sellingUnitIsDefaultSwitchCubit =>
      productFormManager.sellingUnitManager.isDefaultCubit;

  EnumOptionCubit<ProductType> get productTypeNameFieldCubit =>
      productFormManager.productTypeManager.nameCubit;

  TextFieldCubit get descriptionFieldCubit =>
      productFormManager.descriptionCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    productFormManager.clear();
    emit(const EditProductState());
  }

  void initialize(ProductEntity? product) {
    final bool isUpdate = product?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        productId: product?.id,
        shopId: shopId,
      ),
    );

    if (!isUpdate || product == null) return;

    nameFieldCubit.onChanged(product.name);

    barCodeFieldCubit.onChanged(product.barCode);

    brandFieldCubit.onChanged(product.brand);

    vatFieldCubit.onChanged(product.vat?.toFormattedString());

    durationFieldCubit.onChanged(product.duration.toString());

    ratingCountFieldCubit.onChanged(product.ratingCount.toString());

    ratingFieldCubit.onChanged(product.rating?.toFormattedString());

    isActiveSwitchCubit.toggle(value: product.isActive);

    isFeaturedSwitchCubit.toggle(value: product.isFeatured);

    shopCategoryIdFieldCubit.onChanged(product.shopCategory?.id);

    shopCategoryNameFieldCubit.onChanged(product.shopCategory?.name);

    shopCategoryImageFieldCubit.onChanged(product.shopCategory?.image);

    productCategoryIdFieldCubit.onChanged(product.productCategory?.id);

    productCategoryNameFieldCubit.onChanged(product.productCategory?.name);

    productCategoryImageFieldCubit.onChanged(product.productCategory?.image);

    durationUnitUnitIdFieldCubit.onChanged(product.durationUnit?.unitId);

    durationUnitUnitNameFieldCubit.onChanged(product.durationUnit?.unitName);

    durationUnitShortNameFieldCubit.onChanged(product.durationUnit?.shortName);

    durationUnitConversionFactorFieldCubit
        .onChanged(product.durationUnit?.conversionFactor?.toFormattedString());

    sellingUnitIdFieldCubit.onChanged(product.sellingUnit?.id);

    sellingUnitUnitPriceFieldCubit
        .onChanged(product.sellingUnit?.unitPrice?.toFormattedString());

    sellingUnitIsDefaultSwitchCubit.toggle(
        value: product.sellingUnit?.isDefault);

    descriptionFieldCubit.onChanged(product.description);
  }

  // -------- Submit Product Edit Form -------------
  void submitProductForm({String? productId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        productFormManager.validate(isCreating: productId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Product Form validation failed')));
      return;
    }

    submit(productId: productId);
  }

  // ----- Save / Update the Product Entity -------
  Future<void> submit({String? productId}) async {
    final ProductFormData? productFormData =
        _buildProductFormData(productId: productId);

    if (productFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Product Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (productId == null) {
        productId = await productDataManager.saveProductInfo(
            productFormData: productFormData);
      } else {
        await productDataManager.updateProductInfo(
            productFormData: productFormData);
      }

      await productImageStateManager.uploadImage(
        productId: productId,
        shopId: state.shopId,
        pickedFile: productFormManager.imgUrlPickedFile,
        cubit: imgUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ProductFormData? _buildProductFormData({String? productId}) {
    final ProductEntity? productEntity = productFormManager.getProductEntity(
      productId: productId ?? state.productId,
      shopCategory: shopCategorySelectionCubit.selectedShopCategory,
      productCategory: productCategorySelectionCubit.selectedProductCategory,
      durationUnit: durationUnitSelectionCubit.selectedUnit,
    );

    return productDataBuilder.buildFormData(
      productEntity: productEntity,
      shopId: state.shopId,
    );
  }
}
