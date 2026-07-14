import 'package:product/domain/entities/selling_unit_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:unit/domain/entities/unit_entity.dart';

import 'package:product/domain/entities/discount_entity.dart';

import 'package:product/applications/managers/discount_form_manager.dart';

import 'package:product/domain/entities/product_offer_entity.dart';

import 'package:product/applications/managers/product_offer_form_manager.dart';

import 'package:data_parser/data_parser.dart';

class SellingUnitFormManager {
  SellingUnitFormManager({
    required this.unitPriceFieldCubit,
    required this.discountFormManager,
    required this.productOfferFormManager,
    required this.isDefaultSwitchCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit unitPriceFieldCubit;

  final DiscountFormManager discountFormManager;

  final ProductOfferFormManager productOfferFormManager;

  final SwitchCubit isDefaultSwitchCubit;

  // ------- Getters -------

  TextFieldCubit get unitPriceCubit => unitPriceFieldCubit;

  DiscountFormManager get discountManager => discountFormManager;

  ProductOfferFormManager get productOfferManager => productOfferFormManager;

  SwitchCubit get isDefaultCubit => isDefaultSwitchCubit;

  // ------- Value getters -------

  double? get unitPrice => unitPriceFieldCubit.state.value?.toDouble();

  DiscountEntity? get discount => discountFormManager.getDiscountEntity();

  ProductOfferEntity? get productOffer =>
      productOfferFormManager.getProductOfferEntity();

  bool? get isDefault => isDefaultSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      discountFormManager.validate(isCreating: isCreating),
      productOfferFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == true);
  }

  // ------- Clear all -------
  void clear() {
    unitPriceFieldCubit.clear();

    discountFormManager.clear();

    productOfferFormManager.clear();

    isDefaultSwitchCubit.clear();

    debugPrint('SellingUnitFormManager | clear |'
        '\n unitPrice: ${unitPriceFieldCubit.state.value}'
        '\n isDefault: ${isDefaultSwitchCubit.state.value}');
  }

  /// ------- Get SellingUnitEntity from form -------
  SellingUnitEntity? getSellingUnitEntity({
    String? productId,
    UnitEntity? unit,
  }) {
    // Validation is only required if creating a new product
    final bool isCreating = productId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SellingUnitEntity(
      id: productId,
      unitPrice: unitPrice,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      unit: unit,
      discount: discount,
      productOffer: productOffer,
      isDefault: isDefault,
    );
  }
}
