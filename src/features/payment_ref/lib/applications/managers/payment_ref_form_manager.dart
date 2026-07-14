import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class PaymentRefFormManager {
  PaymentRefFormManager({
    required this.paymentIdFieldCubit,
    required this.referenceIdFieldCubit,
    required this.referenceLabelFieldCubit,
    required this.amountFieldCubit,
    required this.purposeFieldCubit,
    required this.paymentStatusFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit paymentIdFieldCubit;

  final TextFieldCubit referenceIdFieldCubit;

  final TextFieldCubit referenceLabelFieldCubit;

  final TextFieldCubit amountFieldCubit;

  final EnumOptionCubit<PaymentPurpose> purposeFieldCubit;

  final EnumOptionCubit<PaymentStatus> paymentStatusFieldCubit;

  // ------- Getters -------

  TextFieldCubit get paymentIdCubit => paymentIdFieldCubit;

  TextFieldCubit get referenceIdCubit => referenceIdFieldCubit;

  TextFieldCubit get referenceLabelCubit => referenceLabelFieldCubit;

  TextFieldCubit get amountCubit => amountFieldCubit;

  EnumOptionCubit<PaymentPurpose> get purposeCubit => purposeFieldCubit;

  EnumOptionCubit<PaymentStatus> get paymentStatusCubit =>
      paymentStatusFieldCubit;

  // ------- Value getters -------

  String? get paymentId => paymentIdFieldCubit.state.value;

  String? get referenceId => referenceIdFieldCubit.state.value;

  String? get referenceLabel => referenceLabelFieldCubit.state.value;

  double? get amount => amountFieldCubit.state.value?.toDouble();

  PaymentPurpose? get purpose => purposeFieldCubit.state.selectedOption?.type;

  PaymentStatus? get paymentStatus =>
      paymentStatusFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    paymentIdFieldCubit.clear();

    referenceIdFieldCubit.clear();

    referenceLabelFieldCubit.clear();

    amountFieldCubit.clear();

    purposeFieldCubit.unSelectOption();

    paymentStatusFieldCubit.unSelectOption();

    debugPrint('PaymentRefFormManager | clear |'
        '\n paymentId: ${paymentIdFieldCubit.state.value}'
        '\n referenceId: ${referenceIdFieldCubit.state.value}'
        '\n referenceLabel: ${referenceLabelFieldCubit.state.value}'
        '\n amount: ${amountFieldCubit.state.value}'
        '\n purpose: ${purposeFieldCubit.state.selectedOption?.type?.name}'
        '\n paymentStatus: ${paymentStatusFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get PaymentRefEntity from form -------
  PaymentRefEntity? getPaymentRefEntity({
    String? paymentRefId,
  }) {
    // Validation is only required if creating a new paymentRef
    final bool isCreating = paymentRefId == null;

    if (!validate(isCreating: isCreating)) return null;

    return PaymentRefEntity(
      id: paymentRefId,
      paymentId: paymentId,
      referenceId: referenceId,
      referenceLabel: referenceLabel,
      amount: amount,
      createdAt: isCreating ? DateTime.now() : null,
      purpose: purpose,
      paymentStatus: paymentStatus,
    );
  }
}
