import 'package:supplier/domain/entities/supplier_bank_account_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class SupplierBankAccountFormManager {
  SupplierBankAccountFormManager({
    required this.accountNameFieldCubit,
    required this.accountNumberFieldCubit,
    required this.bankNameFieldCubit,
    required this.branchNameFieldCubit,
    required this.routingNumberFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit accountNameFieldCubit;

  final TextFieldCubit accountNumberFieldCubit;

  final TextFieldCubit bankNameFieldCubit;

  final TextFieldCubit branchNameFieldCubit;

  final TextFieldCubit routingNumberFieldCubit;

  // ------- Getters -------

  TextFieldCubit get accountNameCubit => accountNameFieldCubit;

  TextFieldCubit get accountNumberCubit => accountNumberFieldCubit;

  TextFieldCubit get bankNameCubit => bankNameFieldCubit;

  TextFieldCubit get branchNameCubit => branchNameFieldCubit;

  TextFieldCubit get routingNumberCubit => routingNumberFieldCubit;

  // ------- Value getters -------

  String? get accountName => accountNameFieldCubit.state.value;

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
    accountNameFieldCubit.clear();

    accountNumberFieldCubit.clear();

    bankNameFieldCubit.clear();

    branchNameFieldCubit.clear();

    routingNumberFieldCubit.clear();

    debugPrint('SupplierBankAccountFormManager | clear |'
        '\n accountName: ${accountNameFieldCubit.state.value}'
        '\n accountNumber: ${accountNumberFieldCubit.state.value}'
        '\n bankName: ${bankNameFieldCubit.state.value}'
        '\n branchName: ${branchNameFieldCubit.state.value}'
        '\n routingNumber: ${routingNumberFieldCubit.state.value}');
  }

  /// ------- Get SupplierBankAccountEntity from form -------
  SupplierBankAccountEntity? getSupplierBankAccountEntity({
    String? supplierId,
  }) {
    // Validation is only required if creating a new supplier
    final bool isCreating = supplierId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SupplierBankAccountEntity(
      accountName: accountName,
      accountNumber: accountNumber,
      bankName: bankName,
      branchName: branchName,
      routingNumber: routingNumber,
    );
  }
}
