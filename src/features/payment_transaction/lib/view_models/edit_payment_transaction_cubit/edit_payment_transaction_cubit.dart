import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment_transaction/data/enums/payment_gateway.dart';

import 'package:payment_transaction/data/enums/transaction_status.dart';

import 'package:payment_transaction/data/enums/verification_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:payment_transaction/applications/data/builders/i_builder/i_payment_transaction_data_builder.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_form_data.dart';
import 'package:payment_transaction/applications/managers/payment_transaction_data_manager.dart';
import 'package:payment_transaction/applications/managers/payment_transaction_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:payment_transaction/payment_transaction.dart';

part 'edit_payment_transaction_state.dart';

class EditPaymentTransactionCubit extends Cubit<EditPaymentTransactionState> {
  EditPaymentTransactionCubit({
    required this.paymentTransactionFormManager,
    required this.paymentTransactionDataManager,
    required this.paymentTransactionDataBuilder,
    required this.paymentSelectionCubit,
  }) : super(const EditPaymentTransactionState());

  // ------- Field declarations -------
  final PaymentTransactionFormManager paymentTransactionFormManager;
  final PaymentTransactionDataManager paymentTransactionDataManager;
  final IPaymentTransactionDataBuilder paymentTransactionDataBuilder;

  final PaymentSelectionCubit paymentSelectionCubit;

  TextFieldCubit get gatewayPaymentIdFieldCubit =>
      paymentTransactionFormManager.gatewayPaymentIdCubit;

  TextFieldCubit get senderNumberFieldCubit =>
      paymentTransactionFormManager.senderNumberCubit;

  TextFieldCubit get amountFieldCubit =>
      paymentTransactionFormManager.amountCubit;

  TextFieldCubit get gatewayFeeAmountFieldCubit =>
      paymentTransactionFormManager.gatewayFeeAmountCubit;

  TextFieldCubit get netReceivedAmountFieldCubit =>
      paymentTransactionFormManager.netReceivedAmountCubit;

  TextFieldCubit get attemptCountFieldCubit =>
      paymentTransactionFormManager.attemptCountCubit;

  DateTimeCubit get verifiedAtFieldCubit =>
      paymentTransactionFormManager.verifiedAtCubit;

  DateTimeCubit get completedAtFieldCubit =>
      paymentTransactionFormManager.completedAtCubit;

  TextFieldCubit get verifiedByIdFieldCubit =>
      paymentTransactionFormManager.verifiedByManager.idCubit;

  TextFieldCubit get verifiedByNameFieldCubit =>
      paymentTransactionFormManager.verifiedByManager.nameCubit;

  EnumOptionCubit<PaymentMethod> get paymentMethodNameFieldCubit =>
      paymentTransactionFormManager.paymentMethodManager.nameCubit;

  EnumOptionCubit<PaymentGateway> get gatewayNameFieldCubit =>
      paymentTransactionFormManager.gatewayManager.nameCubit;

  EnumOptionCubit<TransactionStatus> get transactionStatusNameFieldCubit =>
      paymentTransactionFormManager.transactionStatusManager.nameCubit;

  EnumOptionCubit<VerificationStatus> get verificationStatusNameFieldCubit =>
      paymentTransactionFormManager.verificationStatusManager.nameCubit;

  TextFieldCubit get failureReasonFieldCubit =>
      paymentTransactionFormManager.failureReasonCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    paymentTransactionFormManager.clear();
    emit(const EditPaymentTransactionState());
  }

  void initialize(PaymentTransactionEntity? paymentTransaction) {
    final bool isUpdate = paymentTransaction?.id != null;
    final String? paymentId = paymentSelectionCubit.selectedPayment?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        paymentTransactionId: paymentTransaction?.id,
        paymentId: paymentId,
      ),
    );

    if (!isUpdate || paymentTransaction == null) return;

    gatewayPaymentIdFieldCubit.onChanged(paymentTransaction.gatewayPaymentId);

    senderNumberFieldCubit.onChanged(paymentTransaction.senderNumber);

    amountFieldCubit.onChanged(paymentTransaction.amount?.toFormattedString());

    gatewayFeeAmountFieldCubit
        .onChanged(paymentTransaction.gatewayFeeAmount?.toFormattedString());

    netReceivedAmountFieldCubit
        .onChanged(paymentTransaction.netReceivedAmount?.toFormattedString());

    attemptCountFieldCubit
        .onChanged(paymentTransaction.attemptCount.toString());

    verifiedByIdFieldCubit.onChanged(paymentTransaction.verifiedBy?.id);

    verifiedByNameFieldCubit.onChanged(paymentTransaction.verifiedBy?.name);

    failureReasonFieldCubit.onChanged(paymentTransaction.failureReason);
  }

  // -------- Submit PaymentTransaction Edit Form -------------
  void submitPaymentTransactionForm({String? paymentTransactionId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        paymentTransactionFormManager.validate(
            isCreating: paymentTransactionId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'PaymentTransaction Form validation failed')));
      return;
    }

    submit(paymentTransactionId: paymentTransactionId);
  }

  // ----- Save / Update the PaymentTransaction Entity -------
  Future<void> submit({String? paymentTransactionId}) async {
    final PaymentTransactionFormData? paymentTransactionFormData =
        _buildPaymentTransactionFormData(
            paymentTransactionId: paymentTransactionId);

    if (paymentTransactionFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid PaymentTransaction Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (paymentTransactionId == null) {
        paymentTransactionId =
            await paymentTransactionDataManager.savePaymentTransactionInfo(
                paymentTransactionFormData: paymentTransactionFormData);
      } else {
        await paymentTransactionDataManager.updatePaymentTransactionInfo(
            paymentTransactionFormData: paymentTransactionFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  PaymentTransactionFormData? _buildPaymentTransactionFormData(
      {String? paymentTransactionId}) {
    final PaymentTransactionEntity? paymentTransactionEntity =
        paymentTransactionFormManager.getPaymentTransactionEntity(
      paymentTransactionId: paymentTransactionId ?? state.paymentTransactionId,
    );

    return paymentTransactionDataBuilder.buildFormData(
      paymentTransactionEntity: paymentTransactionEntity,
      paymentId: state.paymentId,
    );
  }
}
