import 'package:withdrawal_request/data/enums/withdrawal_method.dart';

import 'package:withdrawal_request/data/enums/withdrawal_status.dart';

import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:data_parser/data_parser.dart';

class WithdrawalRequestFormManager {
  WithdrawalRequestFormManager({
    required this.accountNumberFieldCubit,
    required this.amountFieldCubit,
    required this.processedAtFieldCubit,
    required this.paymentMethodFieldCubit,
    required this.statusFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit accountNumberFieldCubit;

  final TextFieldCubit amountFieldCubit;

  final DateTimeCubit processedAtFieldCubit;

  final EnumOptionCubit<WithdrawalMethod> paymentMethodFieldCubit;

  final EnumOptionCubit<WithdrawalStatus> statusFieldCubit;

  // ------- Getters -------

  TextFieldCubit get accountNumberCubit => accountNumberFieldCubit;

  TextFieldCubit get amountCubit => amountFieldCubit;

  DateTimeCubit get processedAtCubit => processedAtFieldCubit;

  EnumOptionCubit<WithdrawalMethod> get paymentMethodCubit =>
      paymentMethodFieldCubit;

  EnumOptionCubit<WithdrawalStatus> get statusCubit => statusFieldCubit;

  // ------- Value getters -------

  String? get accountNumber => accountNumberFieldCubit.state.value;

  double? get amount => amountFieldCubit.state.value?.toDouble();

  DateTime? get processedAt => processedAtFieldCubit.state.value;

  WithdrawalMethod? get paymentMethod =>
      paymentMethodFieldCubit.state.selectedOption?.type;

  WithdrawalStatus? get status => statusFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      amountFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    accountNumberFieldCubit.clear();

    amountFieldCubit.clear();

    processedAtFieldCubit.clear();

    paymentMethodFieldCubit.unSelectOption();

    statusFieldCubit.unSelectOption();

    debugPrint('WithdrawalRequestFormManager | clear |'
        '\n accountNumber: ${accountNumberFieldCubit.state.value}'
        '\n amount: ${amountFieldCubit.state.value}'
        '\n processedAt: ${processedAtFieldCubit.state.value}'
        '\n paymentMethod: ${paymentMethodFieldCubit.state.selectedOption?.type?.name}'
        '\n status: ${statusFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get WithdrawalRequestEntity from form -------
  WithdrawalRequestEntity? getWithdrawalRequestEntity({
    String? withdrawalRequestId,
  }) {
    // Validation is only required if creating a new withdrawalRequest
    final bool isCreating = withdrawalRequestId == null;

    if (!validate(isCreating: isCreating)) return null;

    return WithdrawalRequestEntity(
      id: withdrawalRequestId,
      accountNumber: accountNumber,
      amount: amount,
      processedAt: processedAt,
      createdAt: isCreating ? DateTime.now() : null,
      paymentMethod: paymentMethod,
      status: status,
    );
  }
}
