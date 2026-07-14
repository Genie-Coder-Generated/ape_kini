import 'package:batch_loss/domain/entities/supplier_return_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class SupplierReturnFormManager {
  SupplierReturnFormManager({
    required this.returnedQuantityInBaseUnitFieldCubit,
    required this.refundAmountExpectedFieldCubit,
    required this.reasonFieldCubit,
    required this.acceptedBySupplierSwitchCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit returnedQuantityInBaseUnitFieldCubit;

  final TextFieldCubit refundAmountExpectedFieldCubit;

  final TextFieldCubit reasonFieldCubit;

  final SwitchCubit acceptedBySupplierSwitchCubit;

  // ------- Getters -------

  TextFieldCubit get returnedQuantityInBaseUnitCubit =>
      returnedQuantityInBaseUnitFieldCubit;

  TextFieldCubit get refundAmountExpectedCubit =>
      refundAmountExpectedFieldCubit;

  TextFieldCubit get reasonCubit => reasonFieldCubit;

  SwitchCubit get acceptedBySupplierCubit => acceptedBySupplierSwitchCubit;

  // ------- Value getters -------

  double? get returnedQuantityInBaseUnit =>
      returnedQuantityInBaseUnitFieldCubit.state.value?.toDouble();

  double? get refundAmountExpected =>
      refundAmountExpectedFieldCubit.state.value?.toDouble();

  String? get reason => reasonFieldCubit.state.value;

  bool? get acceptedBySupplier => acceptedBySupplierSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    returnedQuantityInBaseUnitFieldCubit.clear();

    refundAmountExpectedFieldCubit.clear();

    reasonFieldCubit.clear();

    acceptedBySupplierSwitchCubit.clear();

    debugPrint('SupplierReturnFormManager | clear |'
        '\n returnedQuantityInBaseUnit: ${returnedQuantityInBaseUnitFieldCubit.state.value}'
        '\n refundAmountExpected: ${refundAmountExpectedFieldCubit.state.value}'
        '\n reason: ${reasonFieldCubit.state.value}'
        '\n acceptedBySupplier: ${acceptedBySupplierSwitchCubit.state.value}');
  }

  /// ------- Get SupplierReturnEntity from form -------
  SupplierReturnEntity? getSupplierReturnEntity({
    String? batchLossId,
  }) {
    // Validation is only required if creating a new batchLoss
    final bool isCreating = batchLossId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SupplierReturnEntity(
      returnId: batchLossId,
      shopId: batchLossId,
      supplierId: batchLossId,
      productId: batchLossId,
      batchId: batchLossId,
      returnedQuantityInBaseUnit: returnedQuantityInBaseUnit,
      refundAmountExpected: refundAmountExpected,
      returnedAt: DateTime.now(),
      reason: reason,
      acceptedBySupplier: acceptedBySupplier,
    );
  }
}
