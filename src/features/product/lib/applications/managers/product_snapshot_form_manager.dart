import 'package:product/data/enums/product_type.dart';

import 'package:product/domain/entities/product_snapshot_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:product/domain/entities/product_variant_entity.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:shop_category/applications/managers/shop_category_form_manager.dart';

import 'package:product_category/domain/entities/product_category_entity.dart';

import 'package:product_category/applications/managers/product_category_form_manager.dart';

import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';

import 'package:product_sub_category/applications/managers/product_sub_category_form_manager.dart';

import 'package:unit/domain/entities/unit_entity.dart';

import 'package:unit/applications/managers/unit_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class ProductSnapshotFormManager {
  ProductSnapshotFormManager({
    required this.productImageFieldCubit,
    required this.productNameFieldCubit,
    required this.brandFieldCubit,
    required this.durationFieldCubit,
    required this.shopCategoryFormManager,
    required this.productCategoryFormManager,
    required this.productSubCategoryFormManager,
    required this.durationUnitFormManager,
    required this.productTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit productImageFieldCubit;

  final TextFieldCubit productNameFieldCubit;

  final TextFieldCubit brandFieldCubit;

  final TextFieldCubit durationFieldCubit;

  final ShopCategoryFormManager shopCategoryFormManager;

  final ProductCategoryFormManager productCategoryFormManager;

  final ProductSubCategoryFormManager productSubCategoryFormManager;

  final UnitFormManager durationUnitFormManager;

  final EnumOptionCubit<ProductType> productTypeFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get productImageCubit => productImageFieldCubit;

  TextFieldCubit get productNameCubit => productNameFieldCubit;

  TextFieldCubit get brandCubit => brandFieldCubit;

  TextFieldCubit get durationCubit => durationFieldCubit;

  ShopCategoryFormManager get shopCategoryManager => shopCategoryFormManager;

  ProductCategoryFormManager get productCategoryManager =>
      productCategoryFormManager;

  ProductSubCategoryFormManager get productSubCategoryManager =>
      productSubCategoryFormManager;

  UnitFormManager get durationUnitManager => durationUnitFormManager;

  EnumOptionCubit<ProductType> get productTypeCubit => productTypeFieldCubit;

  // ------- Value getters -------

  String? get productImage => productImageFieldCubit.state.imageUrl;
  XFile? get productImagePickedFile => productImageFieldCubit.state.pickedFile;

  String? get productName => productNameFieldCubit.state.value;

  String? get brand => brandFieldCubit.state.value;

  int? get duration => durationFieldCubit.state.value?.toInt();

  ShopCategoryEntity? get shopCategory =>
      shopCategoryFormManager.getShopCategoryEntity();

  ProductCategoryEntity? get productCategory =>
      productCategoryFormManager.getProductCategoryEntity();

  ProductSubCategoryEntity? get productSubCategory =>
      productSubCategoryFormManager.getProductSubCategoryEntity();

  UnitEntity? get durationUnit => durationUnitFormManager.getUnitEntity();

  ProductType? get productType =>
      productTypeFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      shopCategoryFormManager.validate(isCreating: isCreating),
      productCategoryFormManager.validate(isCreating: isCreating),
      productSubCategoryFormManager.validate(isCreating: isCreating),
      durationUnitFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    productImageFieldCubit.clear();

    productNameFieldCubit.clear();

    brandFieldCubit.clear();

    durationFieldCubit.clear();

    shopCategoryFormManager.clear();

    productCategoryFormManager.clear();

    productSubCategoryFormManager.clear();

    durationUnitFormManager.clear();

    productTypeFieldCubit.unSelectOption();

    debugPrint('ProductSnapshotFormManager | clear |'
        '\n productImagePickedFile: ${productImageFieldCubit.state.pickedFile?.path}'
        '\n productName: ${productNameFieldCubit.state.value}'
        '\n brand: ${brandFieldCubit.state.value}'
        '\n duration: ${durationFieldCubit.state.value}'
        '\n productType: ${productTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get ProductSnapshotEntity from form -------
  ProductSnapshotEntity? getProductSnapshotEntity({
    String? productId,
    ProductVariantEntity? variant,
  }) {
    // Validation is only required if creating a new product
    final bool isCreating = productId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ProductSnapshotEntity(
      productId: productId,
      productImage: productImage,
      productName: productName,
      brand: brand,
      duration: duration,
      variant: variant,
      shopCategory: shopCategory,
      productCategory: productCategory,
      productSubCategory: productSubCategory,
      durationUnit: durationUnit,
      productType: productType,
    );
  }
}
