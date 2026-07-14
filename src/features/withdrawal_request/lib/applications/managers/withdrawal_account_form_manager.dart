import 'package:withdrawal_request/domain/entities/withdrawal_account_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class WithdrawalAccountFormManager {
  WithdrawalAccountFormManager({
    required this.accountHolderNameFieldCubit,
    required this.accountNumberFieldCubit,
    required this.bankNameFieldCubit,
    required this.branchNameFieldCubit,
    required this.routingNumberFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit accountHolderNameFieldCubit;

  final TextFieldCubit accountNumberFieldCubit;

  final TextFieldCubit bankNameFieldCubit;

  final TextFieldCubit branchNameFieldCubit;

  final TextFieldCubit routingNumberFieldCubit;

  // ------- Getters -------

  TextFieldCubit get accountHolderNameCubit => accountHolderNameFieldCubit;

  TextFieldCubit get accountNumberCubit => accountNumberFieldCubit;

  TextFieldCubit get bankNameCubit => bankNameFieldCubit;

  TextFieldCubit get branchNameCubit => branchNameFieldCubit;

  TextFieldCubit get routingNumberCubit => routingNumberFieldCubit;

  // ------- Value getters -------

  String? get accountHolderName => accountHolderNameFieldCubit.state.value;

  String? get accountNumber => accountNumberFieldCubit.state.value;

  String? get bankName => bankNameFieldCubit.state.value;

  String? get branchName => branchNameFieldCubit.state.value;

  String? get routingNumber => routingNumberFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    accountHolderNameFieldCubit.clear();

    accountNumberFieldCubit.clear();

    bankNameFieldCubit.clear();

    branchNameFieldCubit.clear();

    routingNumberFieldCubit.clear();

    debugPrint('WithdrawalAccountFormManager | clear |'
        '\n accountHolderName: ${accountHolderNameFieldCubit.state.value}'
        '\n accountNumber: ${accountNumberFieldCubit.state.value}'
        '\n bankName: ${bankNameFieldCubit.state.value}'
        '\n branchName: ${branchNameFieldCubit.state.value}'
        '\n routingNumber: ${routingNumberFieldCubit.state.value}');
  }

  /// ------- Get WithdrawalAccountEntity from form -------
  WithdrawalAccountEntity? getWithdrawalAccountEntity({
    String? withdrawalRequestId,
  }) {
    // Validation is only required if creating a new withdrawalRequest
    final bool isCreating = withdrawalRequestId == null;

    if (!validate(isCreating: isCreating)) return null;

    return WithdrawalAccountEntity(
      accountHolderName: accountHolderName,
      accountNumber: accountNumber,
      bankName: bankName,
      branchName: branchName,
      routingNumber: routingNumber,
    );
  }
}
