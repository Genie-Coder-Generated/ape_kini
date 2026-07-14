import 'package:shop/data/enums/seller_type.dart';

import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:payment/domain/entities/payment_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:data_parser/data_parser.dart';

class PaymentFormManager {
  PaymentFormManager({
    required this.amountFieldCubit,
    required this.sellerTypeFieldCubit,
    required this.purposeFieldCubit,
    required this.paymentStatusFieldCubit,
    required this.referenceLabelFieldCubit,
    required this.currencyFieldCubit,
    required this.invoiceUrlFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit amountFieldCubit;

  final EnumOptionCubit<SellerType> sellerTypeFieldCubit;

  final EnumOptionCubit<PaymentPurpose> purposeFieldCubit;

  final EnumOptionCubit<PaymentStatus> paymentStatusFieldCubit;

  final TextFieldCubit referenceLabelFieldCubit;

  final TextFieldCubit currencyFieldCubit;

  final TextFieldCubit invoiceUrlFieldCubit;

  // ------- Getters -------

  TextFieldCubit get amountCubit => amountFieldCubit;

  EnumOptionCubit<SellerType> get sellerTypeCubit => sellerTypeFieldCubit;

  EnumOptionCubit<PaymentPurpose> get purposeCubit => purposeFieldCubit;

  EnumOptionCubit<PaymentStatus> get paymentStatusCubit =>
      paymentStatusFieldCubit;

  TextFieldCubit get referenceLabelCubit => referenceLabelFieldCubit;

  TextFieldCubit get currencyCubit => currencyFieldCubit;

  TextFieldCubit get invoiceUrlCubit => invoiceUrlFieldCubit;

  // ------- Value getters -------

  double? get amount => amountFieldCubit.state.value?.toDouble();

  SellerType? get sellerType => sellerTypeFieldCubit.state.selectedOption?.type;

  PaymentPurpose? get purpose => purposeFieldCubit.state.selectedOption?.type;

  PaymentStatus? get paymentStatus =>
      paymentStatusFieldCubit.state.selectedOption?.type;

  String? get referenceLabel => referenceLabelFieldCubit.state.value;

  String? get currency => currencyFieldCubit.state.value;

  String? get invoiceUrl => invoiceUrlFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    amountFieldCubit.clear();

    sellerTypeFieldCubit.unSelectOption();

    purposeFieldCubit.unSelectOption();

    paymentStatusFieldCubit.unSelectOption();

    referenceLabelFieldCubit.clear();

    currencyFieldCubit.clear();

    invoiceUrlFieldCubit.clear();

    debugPrint('PaymentFormManager | clear |'
        '\n amount: ${amountFieldCubit.state.value}'
        '\n sellerType: ${sellerTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n purpose: ${purposeFieldCubit.state.selectedOption?.type?.name}'
        '\n paymentStatus: ${paymentStatusFieldCubit.state.selectedOption?.type?.name}'
        '\n referenceLabel: ${referenceLabelFieldCubit.state.value}'
        '\n currency: ${currencyFieldCubit.state.value}'
        '\n invoiceUrl: ${invoiceUrlFieldCubit.state.value}');
  }

  /// ------- Get PaymentEntity from form -------
  PaymentEntity? getPaymentEntity({
    String? paymentId,
  }) {
    // Validation is only required if creating a new payment
    final bool isCreating = paymentId == null;

    if (!validate(isCreating: isCreating)) return null;

    return PaymentEntity(
      id: paymentId,
      amount: amount,
      createdAt: isCreating ? DateTime.now() : null,
      paidAt: DateTime.now(),
      sellerType: sellerType,
      purpose: purpose,
      paymentStatus: paymentStatus,
      referenceLabel: referenceLabel,
    );
  }
}
