import 'package:sell_transaction/domain/entities/sell_transaction_batch_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class SellTransactionBatchFormManager {
  SellTransactionBatchFormManager({
    required this.quantitySoldInBaseUnitFieldCubit,
    required this.batchBaseUnitCostFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit quantitySoldInBaseUnitFieldCubit;

  final TextFieldCubit batchBaseUnitCostFieldCubit;

  // ------- Getters -------

  TextFieldCubit get quantitySoldInBaseUnitCubit =>
      quantitySoldInBaseUnitFieldCubit;

  TextFieldCubit get batchBaseUnitCostCubit => batchBaseUnitCostFieldCubit;

  // ------- Value getters -------

  String? get quantitySoldInBaseUnit =>
      quantitySoldInBaseUnitFieldCubit.state.value;

  String? get batchBaseUnitCost => batchBaseUnitCostFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    quantitySoldInBaseUnitFieldCubit.clear();

    batchBaseUnitCostFieldCubit.clear();

    debugPrint('SellTransactionBatchFormManager | clear |'
        '\n quantitySoldInBaseUnit: ${quantitySoldInBaseUnitFieldCubit.state.value}'
        '\n batchBaseUnitCost: ${batchBaseUnitCostFieldCubit.state.value}');
  }

  /// ------- Get SellTransactionBatchEntity from form -------
  SellTransactionBatchEntity? getSellTransactionBatchEntity({
    String? sellTransactionId,
  }) {
    // Validation is only required if creating a new sellTransaction
    final bool isCreating = sellTransactionId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SellTransactionBatchEntity(
      batchId: sellTransactionId,
      quantitySoldInBaseUnit: quantitySoldInBaseUnit,
      batchBaseUnitCost: batchBaseUnitCost,
    );
  }
}
