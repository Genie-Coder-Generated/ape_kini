import 'package:refund_transaction/data/enums/refund_reason.dart';

import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:refund_transaction/domain/entities/refund_batch_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:data_parser/data_parser.dart';

class RefundTransactionFormManager {
  RefundTransactionFormManager({
    required this.quantityRefundedInSellingUnitFieldCubit,
    required this.quantityRefundedInBaseUnitFieldCubit,
    required this.refundSubtotalFieldCubit,
    required this.refundDiscountFieldCubit,
    required this.refundVatFieldCubit,
    required this.refundAmountFieldCubit,
    required this.profitReversedFieldCubit,
    required this.isRestockedSwitchCubit,
    required this.refundReasonFieldCubit,
    required this.commentFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit quantityRefundedInSellingUnitFieldCubit;

  final TextFieldCubit quantityRefundedInBaseUnitFieldCubit;

  final TextFieldCubit refundSubtotalFieldCubit;

  final TextFieldCubit refundDiscountFieldCubit;

  final TextFieldCubit refundVatFieldCubit;

  final TextFieldCubit refundAmountFieldCubit;

  final TextFieldCubit profitReversedFieldCubit;

  final SwitchCubit isRestockedSwitchCubit;

  final EnumOptionCubit<RefundReason> refundReasonFieldCubit;

  final TextFieldCubit commentFieldCubit;

  // ------- Getters -------

  TextFieldCubit get quantityRefundedInSellingUnitCubit =>
      quantityRefundedInSellingUnitFieldCubit;

  TextFieldCubit get quantityRefundedInBaseUnitCubit =>
      quantityRefundedInBaseUnitFieldCubit;

  TextFieldCubit get refundSubtotalCubit => refundSubtotalFieldCubit;

  TextFieldCubit get refundDiscountCubit => refundDiscountFieldCubit;

  TextFieldCubit get refundVatCubit => refundVatFieldCubit;

  TextFieldCubit get refundAmountCubit => refundAmountFieldCubit;

  TextFieldCubit get profitReversedCubit => profitReversedFieldCubit;

  SwitchCubit get isRestockedCubit => isRestockedSwitchCubit;

  EnumOptionCubit<RefundReason> get refundReasonCubit => refundReasonFieldCubit;

  TextFieldCubit get commentCubit => commentFieldCubit;

  // ------- Value getters -------

  double? get quantityRefundedInSellingUnit =>
      quantityRefundedInSellingUnitFieldCubit.state.value?.toDouble();

  double? get quantityRefundedInBaseUnit =>
      quantityRefundedInBaseUnitFieldCubit.state.value?.toDouble();

  double? get refundSubtotal =>
      refundSubtotalFieldCubit.state.value?.toDouble();

  double? get refundDiscount =>
      refundDiscountFieldCubit.state.value?.toDouble();

  double? get refundVat => refundVatFieldCubit.state.value?.toDouble();

  double? get refundAmount => refundAmountFieldCubit.state.value?.toDouble();

  double? get profitReversed =>
      profitReversedFieldCubit.state.value?.toDouble();

  bool? get isRestocked => isRestockedSwitchCubit.state.value;

  RefundReason? get refundReason =>
      refundReasonFieldCubit.state.selectedOption?.type;

  String? get comment => commentFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      quantityRefundedInSellingUnitFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    quantityRefundedInSellingUnitFieldCubit.clear();

    quantityRefundedInBaseUnitFieldCubit.clear();

    refundSubtotalFieldCubit.clear();

    refundDiscountFieldCubit.clear();

    refundVatFieldCubit.clear();

    refundAmountFieldCubit.clear();

    profitReversedFieldCubit.clear();

    isRestockedSwitchCubit.clear();

    refundReasonFieldCubit.unSelectOption();

    commentFieldCubit.clear();

    debugPrint('RefundTransactionFormManager | clear |'
        '\n quantityRefundedInSellingUnit: ${quantityRefundedInSellingUnitFieldCubit.state.value}'
        '\n quantityRefundedInBaseUnit: ${quantityRefundedInBaseUnitFieldCubit.state.value}'
        '\n refundSubtotal: ${refundSubtotalFieldCubit.state.value}'
        '\n refundDiscount: ${refundDiscountFieldCubit.state.value}'
        '\n refundVat: ${refundVatFieldCubit.state.value}'
        '\n refundAmount: ${refundAmountFieldCubit.state.value}'
        '\n profitReversed: ${profitReversedFieldCubit.state.value}'
        '\n isRestocked: ${isRestockedSwitchCubit.state.value}'
        '\n refundReason: ${refundReasonFieldCubit.state.selectedOption?.type?.name}'
        '\n comment: ${commentFieldCubit.state.value}');
  }

  /// ------- Get RefundTransactionEntity from form -------
  RefundTransactionEntity? getRefundTransactionEntity({
    String? refundTransactionId,
  }) {
    // Validation is only required if creating a new refundTransaction
    final bool isCreating = refundTransactionId == null;

    if (!validate(isCreating: isCreating)) return null;

    return RefundTransactionEntity(
      refundId: refundTransactionId,
      quantityRefundedInSellingUnit: quantityRefundedInSellingUnit,
      isRestocked: isRestocked,
      refundedAt: isCreating ? DateTime.now() : null,
      refundReason: refundReason,
      comment: comment,
    );
  }
}
