import 'package:product/data/enums/discount_type.dart';

import 'package:product/domain/entities/discount_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class DiscountFormManager {
  DiscountFormManager({
    required this.discountAmountFieldCubit,
    required this.discountedPriceFieldCubit,
    required this.minUnitsFieldCubit,
    required this.discountTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit discountAmountFieldCubit;

  final TextFieldCubit discountedPriceFieldCubit;

  final TextFieldCubit minUnitsFieldCubit;

  final EnumOptionCubit<DiscountType> discountTypeFieldCubit;

  // ------- Getters -------

  TextFieldCubit get discountAmountCubit => discountAmountFieldCubit;

  TextFieldCubit get discountedPriceCubit => discountedPriceFieldCubit;

  TextFieldCubit get minUnitsCubit => minUnitsFieldCubit;

  EnumOptionCubit<DiscountType> get discountTypeCubit => discountTypeFieldCubit;

  // ------- Value getters -------

  double? get discountAmount =>
      discountAmountFieldCubit.state.value?.toDouble();

  double? get discountedPrice =>
      discountedPriceFieldCubit.state.value?.toDouble();

  int? get minUnits => minUnitsFieldCubit.state.value?.toInt();

  DiscountType? get discountType =>
      discountTypeFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    discountAmountFieldCubit.clear();

    discountedPriceFieldCubit.clear();

    minUnitsFieldCubit.clear();

    discountTypeFieldCubit.unSelectOption();

    debugPrint('DiscountFormManager | clear |'
        '\n discountAmount: ${discountAmountFieldCubit.state.value}'
        '\n discountedPrice: ${discountedPriceFieldCubit.state.value}'
        '\n minUnits: ${minUnitsFieldCubit.state.value}'
        '\n discountType: ${discountTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get DiscountEntity from form -------
  DiscountEntity? getDiscountEntity({
    String? productId,
  }) {
    // Validation is only required if creating a new product
    final bool isCreating = productId == null;

    if (!validate(isCreating: isCreating)) return null;

    return DiscountEntity(
      discountAmount: discountAmount,
      discountedPrice: discountedPrice,
      minUnits: minUnits,
      discountType: discountType,
    );
  }
}
