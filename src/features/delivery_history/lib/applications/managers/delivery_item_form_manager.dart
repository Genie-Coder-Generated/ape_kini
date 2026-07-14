import 'package:delivery_history/domain/entities/delivery_item_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class DeliveryItemFormManager {
  DeliveryItemFormManager({
    required this.productNameFieldCubit,
    required this.unitFieldCubit,
    required this.quantityFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit productNameFieldCubit;

  final TextFieldCubit unitFieldCubit;

  final TextFieldCubit quantityFieldCubit;

  // ------- Getters -------

  TextFieldCubit get productNameCubit => productNameFieldCubit;

  TextFieldCubit get unitCubit => unitFieldCubit;

  TextFieldCubit get quantityCubit => quantityFieldCubit;

  // ------- Value getters -------

  String? get productName => productNameFieldCubit.state.value;

  String? get unit => unitFieldCubit.state.value;

  int? get quantity => quantityFieldCubit.state.value?.toInt();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    productNameFieldCubit.clear();

    unitFieldCubit.clear();

    quantityFieldCubit.clear();

    debugPrint('DeliveryItemFormManager | clear |'
        '\n productName: ${productNameFieldCubit.state.value}'
        '\n unit: ${unitFieldCubit.state.value}'
        '\n quantity: ${quantityFieldCubit.state.value}');
  }

  /// ------- Get DeliveryItemEntity from form -------
  DeliveryItemEntity? getDeliveryItemEntity({
    String? deliveryHistoryId,
  }) {
    // Validation is only required if creating a new deliveryHistory
    final bool isCreating = deliveryHistoryId == null;

    if (!validate(isCreating: isCreating)) return null;

    return DeliveryItemEntity(
      productName: productName,
      unit: unit,
      quantity: quantity,
    );
  }
}
