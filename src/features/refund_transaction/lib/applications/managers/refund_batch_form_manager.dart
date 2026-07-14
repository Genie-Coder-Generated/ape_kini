import 'package:refund_transaction/domain/entities/refund_batch_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class RefundBatchFormManager {
  RefundBatchFormManager({
    required this.quantityInBaseUnitFieldCubit,
    required this.batchBaseUnitCostFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit quantityInBaseUnitFieldCubit;

  final TextFieldCubit batchBaseUnitCostFieldCubit;

  // ------- Getters -------

  TextFieldCubit get quantityInBaseUnitCubit => quantityInBaseUnitFieldCubit;

  TextFieldCubit get batchBaseUnitCostCubit => batchBaseUnitCostFieldCubit;

  // ------- Value getters -------

  double? get quantityInBaseUnit =>
      quantityInBaseUnitFieldCubit.state.value?.toDouble();

  double? get batchBaseUnitCost =>
      batchBaseUnitCostFieldCubit.state.value?.toDouble();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    quantityInBaseUnitFieldCubit.clear();

    batchBaseUnitCostFieldCubit.clear();

    debugPrint('RefundBatchFormManager | clear |'
        '\n quantityInBaseUnit: ${quantityInBaseUnitFieldCubit.state.value}'
        '\n batchBaseUnitCost: ${batchBaseUnitCostFieldCubit.state.value}');
  }

  /// ------- Get RefundBatchEntity from form -------
  RefundBatchEntity? getRefundBatchEntity({
    String? refundTransactionId,
  }) {
    // Validation is only required if creating a new refundTransaction
    final bool isCreating = refundTransactionId == null;

    if (!validate(isCreating: isCreating)) return null;

    return RefundBatchEntity(
      batchId: refundTransactionId,
      quantityInBaseUnit: quantityInBaseUnit,
      batchBaseUnitCost: batchBaseUnitCost,
    );
  }
}
