import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment_transaction/data/enums/payment_gateway.dart';

import 'package:payment_transaction/data/enums/transaction_status.dart';

import 'package:payment_transaction/data/enums/verification_status.dart';

import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:data_parser/data_parser.dart';

class PaymentTransactionFormManager {
  PaymentTransactionFormManager({
    required this.gatewayPaymentIdFieldCubit,
    required this.senderNumberFieldCubit,
    required this.amountFieldCubit,
    required this.gatewayFeeAmountFieldCubit,
    required this.netReceivedAmountFieldCubit,
    required this.attemptCountFieldCubit,
    required this.verifiedAtFieldCubit,
    required this.completedAtFieldCubit,
    required this.paymentMethodFieldCubit,
    required this.gatewayFieldCubit,
    required this.transactionStatusFieldCubit,
    required this.verificationStatusFieldCubit,
    required this.failureReasonFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit gatewayPaymentIdFieldCubit;

  final TextFieldCubit senderNumberFieldCubit;

  final TextFieldCubit amountFieldCubit;

  final TextFieldCubit gatewayFeeAmountFieldCubit;

  final TextFieldCubit netReceivedAmountFieldCubit;

  final TextFieldCubit attemptCountFieldCubit;

  final DateTimeCubit verifiedAtFieldCubit;

  final DateTimeCubit completedAtFieldCubit;

  final EnumOptionCubit<PaymentMethod> paymentMethodFieldCubit;

  final EnumOptionCubit<PaymentGateway> gatewayFieldCubit;

  final EnumOptionCubit<TransactionStatus> transactionStatusFieldCubit;

  final EnumOptionCubit<VerificationStatus> verificationStatusFieldCubit;

  final TextFieldCubit failureReasonFieldCubit;

  // ------- Getters -------

  TextFieldCubit get gatewayPaymentIdCubit => gatewayPaymentIdFieldCubit;

  TextFieldCubit get senderNumberCubit => senderNumberFieldCubit;

  TextFieldCubit get amountCubit => amountFieldCubit;

  TextFieldCubit get gatewayFeeAmountCubit => gatewayFeeAmountFieldCubit;

  TextFieldCubit get netReceivedAmountCubit => netReceivedAmountFieldCubit;

  TextFieldCubit get attemptCountCubit => attemptCountFieldCubit;

  DateTimeCubit get verifiedAtCubit => verifiedAtFieldCubit;

  DateTimeCubit get completedAtCubit => completedAtFieldCubit;

  EnumOptionCubit<PaymentMethod> get paymentMethodCubit =>
      paymentMethodFieldCubit;

  EnumOptionCubit<PaymentGateway> get gatewayCubit => gatewayFieldCubit;

  EnumOptionCubit<TransactionStatus> get transactionStatusCubit =>
      transactionStatusFieldCubit;

  EnumOptionCubit<VerificationStatus> get verificationStatusCubit =>
      verificationStatusFieldCubit;

  TextFieldCubit get failureReasonCubit => failureReasonFieldCubit;

  // ------- Value getters -------

  String? get gatewayPaymentId => gatewayPaymentIdFieldCubit.state.value;

  String? get senderNumber => senderNumberFieldCubit.state.value;

  double? get amount => amountFieldCubit.state.value?.toDouble();

  double? get gatewayFeeAmount =>
      gatewayFeeAmountFieldCubit.state.value?.toDouble();

  double? get netReceivedAmount =>
      netReceivedAmountFieldCubit.state.value?.toDouble();

  int? get attemptCount => attemptCountFieldCubit.state.value?.toInt();

  DateTime? get verifiedAt => verifiedAtFieldCubit.state.value;

  DateTime? get completedAt => completedAtFieldCubit.state.value;

  PaymentMethod? get paymentMethod =>
      paymentMethodFieldCubit.state.selectedOption?.type;

  PaymentGateway? get gateway => gatewayFieldCubit.state.selectedOption?.type;

  TransactionStatus? get transactionStatus =>
      transactionStatusFieldCubit.state.selectedOption?.type;

  VerificationStatus? get verificationStatus =>
      verificationStatusFieldCubit.state.selectedOption?.type;

  String? get failureReason => failureReasonFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    gatewayPaymentIdFieldCubit.clear();

    senderNumberFieldCubit.clear();

    amountFieldCubit.clear();

    gatewayFeeAmountFieldCubit.clear();

    netReceivedAmountFieldCubit.clear();

    attemptCountFieldCubit.clear();

    verifiedAtFieldCubit.clear();

    completedAtFieldCubit.clear();

    paymentMethodFieldCubit.unSelectOption();

    gatewayFieldCubit.unSelectOption();

    transactionStatusFieldCubit.unSelectOption();

    verificationStatusFieldCubit.unSelectOption();

    failureReasonFieldCubit.clear();

    debugPrint('PaymentTransactionFormManager | clear |'
        '\n gatewayPaymentId: ${gatewayPaymentIdFieldCubit.state.value}'
        '\n senderNumber: ${senderNumberFieldCubit.state.value}'
        '\n amount: ${amountFieldCubit.state.value}'
        '\n gatewayFeeAmount: ${gatewayFeeAmountFieldCubit.state.value}'
        '\n netReceivedAmount: ${netReceivedAmountFieldCubit.state.value}'
        '\n attemptCount: ${attemptCountFieldCubit.state.value}'
        '\n verifiedAt: ${verifiedAtFieldCubit.state.value}'
        '\n completedAt: ${completedAtFieldCubit.state.value}'
        '\n paymentMethod: ${paymentMethodFieldCubit.state.selectedOption?.type?.name}'
        '\n gateway: ${gatewayFieldCubit.state.selectedOption?.type?.name}'
        '\n transactionStatus: ${transactionStatusFieldCubit.state.selectedOption?.type?.name}'
        '\n verificationStatus: ${verificationStatusFieldCubit.state.selectedOption?.type?.name}'
        '\n failureReason: ${failureReasonFieldCubit.state.value}');
  }

  /// ------- Get PaymentTransactionEntity from form -------
  PaymentTransactionEntity? getPaymentTransactionEntity({
    String? paymentTransactionId,
  }) {
    // Validation is only required if creating a new paymentTransaction
    final bool isCreating = paymentTransactionId == null;

    if (!validate(isCreating: isCreating)) return null;

    return PaymentTransactionEntity(
      id: paymentTransactionId,
      gatewayPaymentId: gatewayPaymentId,
      senderNumber: senderNumber,
      amount: amount,
      gatewayFeeAmount: gatewayFeeAmount,
      netReceivedAmount: netReceivedAmount,
      attemptCount: attemptCount,
      verifiedAt: verifiedAt,
      completedAt: completedAt,
      createdAt: isCreating ? DateTime.now() : null,
      paymentMethod: paymentMethod,
      gateway: gateway,
      transactionStatus: transactionStatus,
      verificationStatus: verificationStatus,
      failureReason: failureReason,
    );
  }
}
