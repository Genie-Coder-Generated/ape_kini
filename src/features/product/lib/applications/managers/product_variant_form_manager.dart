import 'package:product/domain/entities/product_variant_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:product/domain/entities/stock_entity.dart';

import 'package:product/applications/managers/stock_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class ProductVariantFormManager {
  ProductVariantFormManager({
    required this.imagesFieldCubit,
    required this.colorFieldCubit,
    required this.nameFieldCubit,
    required this.descriptionFieldCubit,
    required this.sizeFieldCubit,
    required this.extraPriceFieldCubit,
    required this.isActiveSwitchCubit,
    required this.stockFormManager,
  });

  // ------- Declare Fields -------

  final List<ImageFieldCubit> imagesFieldCubit;

  final TextFieldCubit colorFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  final TextFieldCubit sizeFieldCubit;

  final TextFieldCubit extraPriceFieldCubit;

  final SwitchCubit isActiveSwitchCubit;

  final StockFormManager stockFormManager;

  // ------- Getters -------

  List<ImageFieldCubit> get imagesCubit => imagesFieldCubit;

  TextFieldCubit get colorCubit => colorFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  TextFieldCubit get sizeCubit => sizeFieldCubit;

  TextFieldCubit get extraPriceCubit => extraPriceFieldCubit;

  SwitchCubit get isActiveCubit => isActiveSwitchCubit;

  StockFormManager get stockManager => stockFormManager;

  // ------- Value getters -------

  List<String>? get images => imagesFieldCubit
      .map((cubit) => cubit.state.imageUrl)
      .whereType<String>()
      .toList();
  List<XFile>? get imagesPickedFiles => imagesFieldCubit
      .map((cubit) => cubit.state.pickedFile)
      .whereType<XFile>()
      .toList();

  String? get color => colorFieldCubit.state.value;

  String? get name => nameFieldCubit.state.value;

  String? get description => descriptionFieldCubit.state.value;

  String? get size => sizeFieldCubit.state.value;

  double? get extraPrice => extraPriceFieldCubit.state.value?.toDouble();

  bool? get isActive => isActiveSwitchCubit.state.value;

  StockEntity? get stock => stockFormManager.getStockEntity();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      stockFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == true);
  }

  // ------- Clear all -------
  void clear() {
    for (final cubit in imagesFieldCubit) {
      cubit.clear();
    }

    colorFieldCubit.clear();

    nameFieldCubit.clear();

    descriptionFieldCubit.clear();

    sizeFieldCubit.clear();

    extraPriceFieldCubit.clear();

    isActiveSwitchCubit.clear();

    stockFormManager.clear();

    debugPrint('ProductVariantFormManager | clear |'
        '\n imagesPickedFiles count: ${imagesPickedFiles?.length ?? 0}'
        '\n color: ${colorFieldCubit.state.value}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n description: ${descriptionFieldCubit.state.value}'
        '\n size: ${sizeFieldCubit.state.value}'
        '\n extraPrice: ${extraPriceFieldCubit.state.value}'
        '\n isActive: ${isActiveSwitchCubit.state.value}');
  }

  /// ------- Get ProductVariantEntity from form -------
  ProductVariantEntity? getProductVariantEntity({
    String? productId,
  }) {
    // Validation is only required if creating a new product
    final bool isCreating = productId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ProductVariantEntity(
      images: images,
      color: color,
      id: productId,
      name: name,
      description: description,
      size: size,
      extraPrice: extraPrice,
      isActive: isActive,
      stock: stock,
    );
  }
}
