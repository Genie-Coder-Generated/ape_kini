import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:data_parser/data_parser.dart';

class DeliveryItemFormManager {
  DeliveryItemFormManager({
    required this.deliveredQtyFieldCubit,
    required this.isReturnSwitchCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit deliveredQtyFieldCubit;

  final SwitchCubit isReturnSwitchCubit;

  // ------- Getters -------

  TextFieldCubit get deliveredQtyCubit => deliveredQtyFieldCubit;

  SwitchCubit get isReturnCubit => isReturnSwitchCubit;

  // ------- Value getters -------

  double? get deliveredQty => deliveredQtyFieldCubit.state.value?.toDouble();

  bool? get isReturn => isReturnSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      deliveredQtyFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    deliveredQtyFieldCubit.clear();

    isReturnSwitchCubit.clear();

    debugPrint('DeliveryItemFormManager | clear |'
        '\n deliveredQty: ${deliveredQtyFieldCubit.state.value}'
        '\n isReturn: ${isReturnSwitchCubit.state.value}');
  }

  /// ------- Get DeliveryItemEntity from form -------
  DeliveryItemEntity? getDeliveryItemEntity({
    String? deliveryItemId,
  }) {
    // Validation is only required if creating a new deliveryItem
    final bool isCreating = deliveryItemId == null;

    if (!validate(isCreating: isCreating)) return null;

    return DeliveryItemEntity(
      id: deliveryItemId,
      deliveredQty: deliveredQty,
      isReturn: isReturn,
    );
  }
}
