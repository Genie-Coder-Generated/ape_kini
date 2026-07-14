import 'package:product/data/enums/product_type.dart';

import 'package:product/domain/entities/product_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:product/domain/entities/product_variant_entity.dart';

import 'package:product/domain/entities/selling_measurement_entity.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:product_category/domain/entities/product_category_entity.dart';

import 'package:unit/domain/entities/unit_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class ProductFormManager {
  ProductFormManager({
    required this.imgUrlFieldCubit,
    required this.nameFieldCubit,
    required this.barCodeFieldCubit,
    required this.brandFieldCubit,
    required this.vatFieldCubit,
    required this.durationFieldCubit,
    required this.ratingCountFieldCubit,
    required this.ratingFieldCubit,
    required this.isActiveSwitchCubit,
    required this.isFeaturedSwitchCubit,
    required this.productTypeFieldCubit,
    required this.descriptionFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imgUrlFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit barCodeFieldCubit;

  final TextFieldCubit brandFieldCubit;

  final TextFieldCubit vatFieldCubit;

  final TextFieldCubit durationFieldCubit;

  final TextFieldCubit ratingCountFieldCubit;

  final TextFieldCubit ratingFieldCubit;

  final SwitchCubit isActiveSwitchCubit;

  final SwitchCubit isFeaturedSwitchCubit;

  final EnumOptionCubit<ProductType> productTypeFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get imgUrlCubit => imgUrlFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get barCodeCubit => barCodeFieldCubit;

  TextFieldCubit get brandCubit => brandFieldCubit;

  TextFieldCubit get vatCubit => vatFieldCubit;

  TextFieldCubit get durationCubit => durationFieldCubit;

  TextFieldCubit get ratingCountCubit => ratingCountFieldCubit;

  TextFieldCubit get ratingCubit => ratingFieldCubit;

  SwitchCubit get isActiveCubit => isActiveSwitchCubit;

  SwitchCubit get isFeaturedCubit => isFeaturedSwitchCubit;

  EnumOptionCubit<ProductType> get productTypeCubit => productTypeFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  // ------- Value getters -------

  String? get imgUrl => imgUrlFieldCubit.state.imageUrl;
  XFile? get imgUrlPickedFile => imgUrlFieldCubit.state.pickedFile;

  String? get name => nameFieldCubit.state.value;

  String? get barCode => barCodeFieldCubit.state.value;

  String? get brand => brandFieldCubit.state.value;

  double? get vat => vatFieldCubit.state.value?.toDouble();

  int? get duration => durationFieldCubit.state.value?.toInt();

  int? get ratingCount => ratingCountFieldCubit.state.value?.toInt();

  double? get rating => ratingFieldCubit.state.value?.toDouble();

  bool? get isActive => isActiveSwitchCubit.state.value;

  bool? get isFeatured => isFeaturedSwitchCubit.state.value;

  ProductType? get productType =>
      productTypeFieldCubit.state.selectedOption?.type;

  String? get description => descriptionFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      nameFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imgUrlFieldCubit.clear();

    nameFieldCubit.clear();

    barCodeFieldCubit.clear();

    brandFieldCubit.clear();

    vatFieldCubit.clear();

    durationFieldCubit.clear();

    ratingCountFieldCubit.clear();

    ratingFieldCubit.clear();

    isActiveSwitchCubit.clear();

    isFeaturedSwitchCubit.clear();

    productTypeFieldCubit.unSelectOption();

    descriptionFieldCubit.clear();

    debugPrint('ProductFormManager | clear |'
        '\n imgUrlPickedFile: ${imgUrlFieldCubit.state.pickedFile?.path}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n barCode: ${barCodeFieldCubit.state.value}'
        '\n brand: ${brandFieldCubit.state.value}'
        '\n vat: ${vatFieldCubit.state.value}'
        '\n duration: ${durationFieldCubit.state.value}'
        '\n ratingCount: ${ratingCountFieldCubit.state.value}'
        '\n rating: ${ratingFieldCubit.state.value}'
        '\n isActive: ${isActiveSwitchCubit.state.value}'
        '\n isFeatured: ${isFeaturedSwitchCubit.state.value}'
        '\n productType: ${productTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n description: ${descriptionFieldCubit.state.value}');
  }

  /// ------- Get ProductEntity from form -------
  ProductEntity? getProductEntity({
    String? productId,
    ShopCategoryEntity? shopCategory,
    ProductCategoryEntity? productCategory,
    UnitEntity? durationUnit,
  }) {
    // Validation is only required if creating a new product
    final bool isCreating = productId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ProductEntity(
      id: productId,
      imgUrl: imgUrl,
      name: name,
      barCode: barCode,
      brand: brand,
      vat: vat,
      duration: duration,
      ratingCount: ratingCount,
      rating: rating,
      isActive: isActive,
      isFeatured: isFeatured,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      shopCategory: shopCategory,
      productCategory: productCategory,
      durationUnit: durationUnit,
      productType: productType,
      description: description,
    );
  }
}
