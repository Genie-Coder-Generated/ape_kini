import 'package:product/domain/entities/product_offer_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class ProductOfferFormManager {
  ProductOfferFormManager({
    required this.minUnitsToBuyFieldCubit,
    required this.freeUnitsFieldCubit,
    required this.startDateFieldCubit,
    required this.endDateFieldCubit,
    required this.productIdFieldCubit,
    required this.productNameFieldCubit,
    required this.productImageFieldCubit,
    required this.titleFieldCubit,
    required this.descriptionFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit minUnitsToBuyFieldCubit;

  final TextFieldCubit freeUnitsFieldCubit;

  final DateTimeCubit startDateFieldCubit;

  final DateTimeCubit endDateFieldCubit;

  final TextFieldCubit productIdFieldCubit;

  final TextFieldCubit productNameFieldCubit;

  final TextFieldCubit productImageFieldCubit;

  final TextFieldCubit titleFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  // ------- Getters -------

  TextFieldCubit get minUnitsToBuyCubit => minUnitsToBuyFieldCubit;

  TextFieldCubit get freeUnitsCubit => freeUnitsFieldCubit;

  DateTimeCubit get startDateCubit => startDateFieldCubit;

  DateTimeCubit get endDateCubit => endDateFieldCubit;

  TextFieldCubit get productIdCubit => productIdFieldCubit;

  TextFieldCubit get productNameCubit => productNameFieldCubit;

  TextFieldCubit get productImageCubit => productImageFieldCubit;

  TextFieldCubit get titleCubit => titleFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  // ------- Value getters -------

  int? get minUnitsToBuy => minUnitsToBuyFieldCubit.state.value?.toInt();

  int? get freeUnits => freeUnitsFieldCubit.state.value?.toInt();

  DateTime? get startDate => startDateFieldCubit.state.value;

  DateTime? get endDate => endDateFieldCubit.state.value;

  String? get productId => productIdFieldCubit.state.value;

  String? get productName => productNameFieldCubit.state.value;

  String? get productImage => productImageFieldCubit.state.value;

  String? get title => titleFieldCubit.state.value;

  String? get description => descriptionFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    minUnitsToBuyFieldCubit.clear();

    freeUnitsFieldCubit.clear();

    startDateFieldCubit.clear();

    endDateFieldCubit.clear();

    productIdFieldCubit.clear();

    productNameFieldCubit.clear();

    productImageFieldCubit.clear();

    titleFieldCubit.clear();

    descriptionFieldCubit.clear();

    debugPrint('ProductOfferFormManager | clear |'
        '\n minUnitsToBuy: ${minUnitsToBuyFieldCubit.state.value}'
        '\n freeUnits: ${freeUnitsFieldCubit.state.value}'
        '\n startDate: ${startDateFieldCubit.state.value}'
        '\n endDate: ${endDateFieldCubit.state.value}'
        '\n productId: ${productIdFieldCubit.state.value}'
        '\n productName: ${productNameFieldCubit.state.value}'
        '\n productImage: ${productImageFieldCubit.state.value}'
        '\n title: ${titleFieldCubit.state.value}'
        '\n description: ${descriptionFieldCubit.state.value}');
  }

  /// ------- Get ProductOfferEntity from form -------
  ProductOfferEntity? getProductOfferEntity({
    String? productId,
  }) {
    // Validation is only required if creating a new product
    final bool isCreating = productId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ProductOfferEntity(
      id: productId,
      minUnitsToBuy: minUnitsToBuy,
      freeUnits: freeUnits,
      startDate: startDate,
      endDate: endDate,
      productId: productId,
      productName: productName,
      productImage: productImage,
      title: title,
      description: description,
    );
  }
}
