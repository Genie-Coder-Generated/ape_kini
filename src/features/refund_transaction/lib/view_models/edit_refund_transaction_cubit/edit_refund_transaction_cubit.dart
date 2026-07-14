import 'package:refund_transaction/data/enums/refund_reason.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:refund_transaction/applications/data/builders/i_builder/i_refund_transaction_data_builder.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_form_data.dart';
import 'package:refund_transaction/applications/managers/refund_transaction_data_manager.dart';
import 'package:refund_transaction/applications/managers/refund_transaction_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:refund_transaction/refund_transaction.dart';

part 'edit_refund_transaction_state.dart';

class EditRefundTransactionCubit extends Cubit<EditRefundTransactionState> {
  EditRefundTransactionCubit({
    required this.refundTransactionFormManager,
    required this.refundTransactionDataManager,
    required this.refundTransactionDataBuilder,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const EditRefundTransactionState());

  // ------- Field declarations -------
  final RefundTransactionFormManager refundTransactionFormManager;
  final RefundTransactionDataManager refundTransactionDataManager;
  final IRefundTransactionDataBuilder refundTransactionDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  TextFieldCubit get quantityRefundedInSellingUnitFieldCubit =>
      refundTransactionFormManager.quantityRefundedInSellingUnitCubit;

  TextFieldCubit get quantityRefundedInBaseUnitFieldCubit =>
      refundTransactionFormManager.quantityRefundedInBaseUnitCubit;

  TextFieldCubit get refundSubtotalFieldCubit =>
      refundTransactionFormManager.refundSubtotalCubit;

  TextFieldCubit get refundDiscountFieldCubit =>
      refundTransactionFormManager.refundDiscountCubit;

  TextFieldCubit get refundVatFieldCubit =>
      refundTransactionFormManager.refundVatCubit;

  TextFieldCubit get refundAmountFieldCubit =>
      refundTransactionFormManager.refundAmountCubit;

  TextFieldCubit get profitReversedFieldCubit =>
      refundTransactionFormManager.profitReversedCubit;

  SwitchCubit get isRestockedSwitchCubit =>
      refundTransactionFormManager.isRestockedCubit;

  EnumOptionCubit<RefundReason> get refundReasonNameFieldCubit =>
      refundTransactionFormManager.refundReasonManager.nameCubit;

  TextFieldCubit get commentFieldCubit =>
      refundTransactionFormManager.commentCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    refundTransactionFormManager.clear();
    emit(const EditRefundTransactionState());
  }

  void initialize(RefundTransactionEntity? refundTransaction) {
    final bool isUpdate = refundTransaction?.refundId != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        refundTransactionId: refundTransaction?.refundId,
        shopId: shopId,
        branchId: branchId,
      ),
    );

    if (!isUpdate || refundTransaction == null) return;

    quantityRefundedInSellingUnitFieldCubit.onChanged(
        refundTransaction.quantityRefundedInSellingUnit?.toFormattedString());

    quantityRefundedInBaseUnitFieldCubit.onChanged(
        refundTransaction.quantityRefundedInBaseUnit?.toFormattedString());

    refundSubtotalFieldCubit
        .onChanged(refundTransaction.refundSubtotal?.toFormattedString());

    refundDiscountFieldCubit
        .onChanged(refundTransaction.refundDiscount?.toFormattedString());

    refundVatFieldCubit
        .onChanged(refundTransaction.refundVat?.toFormattedString());

    refundAmountFieldCubit
        .onChanged(refundTransaction.refundAmount?.toFormattedString());

    profitReversedFieldCubit
        .onChanged(refundTransaction.profitReversed?.toFormattedString());

    isRestockedSwitchCubit.toggle(value: refundTransaction.isRestocked);

    commentFieldCubit.onChanged(refundTransaction.comment);
  }

  // -------- Submit RefundTransaction Edit Form -------------
  void submitRefundTransactionForm({String? refundTransactionId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        refundTransactionFormManager.validate(
            isCreating: refundTransactionId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'RefundTransaction Form validation failed')));
      return;
    }

    submit(refundTransactionId: refundTransactionId);
  }

  // ----- Save / Update the RefundTransaction Entity -------
  Future<void> submit({String? refundTransactionId}) async {
    final RefundTransactionFormData? refundTransactionFormData =
        _buildRefundTransactionFormData(
            refundTransactionId: refundTransactionId);

    if (refundTransactionFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid RefundTransaction Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (refundTransactionId == null) {
        refundTransactionId =
            await refundTransactionDataManager.saveRefundTransactionInfo(
                refundTransactionFormData: refundTransactionFormData);
      } else {
        await refundTransactionDataManager.updateRefundTransactionInfo(
            refundTransactionFormData: refundTransactionFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  RefundTransactionFormData? _buildRefundTransactionFormData(
      {String? refundTransactionId}) {
    final RefundTransactionEntity? refundTransactionEntity =
        refundTransactionFormManager.getRefundTransactionEntity(
      refundTransactionId: refundTransactionId ?? state.refundTransactionId,
    );

    return refundTransactionDataBuilder.buildFormData(
      refundTransactionEntity: refundTransactionEntity,
      shopId: state.shopId,
      branchId: state.branchId,
    );
  }
}
