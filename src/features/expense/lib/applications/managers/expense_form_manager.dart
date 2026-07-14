import 'package:expense/data/enums/expense_category.dart';

import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:expense/domain/entities/expense_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:staff/domain/entities/staff_entity.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class ExpenseFormManager {
  ExpenseFormManager({
    required this.receiptUrlFieldCubit,
    required this.titleFieldCubit,
    required this.descriptionFieldCubit,
    required this.referenceIdFieldCubit,
    required this.amountFieldCubit,
    required this.isVerifiedSwitchCubit,
    required this.expenseDateFieldCubit,
    required this.expenseCategoryFieldCubit,
    required this.paymentMethodFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit receiptUrlFieldCubit;

  final TextFieldCubit titleFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  final TextFieldCubit referenceIdFieldCubit;

  final TextFieldCubit amountFieldCubit;

  final SwitchCubit isVerifiedSwitchCubit;

  final DateTimeCubit expenseDateFieldCubit;

  final EnumOptionCubit<ExpenseCategory> expenseCategoryFieldCubit;

  final EnumOptionCubit<PaymentMethod> paymentMethodFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get receiptUrlCubit => receiptUrlFieldCubit;

  TextFieldCubit get titleCubit => titleFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  TextFieldCubit get referenceIdCubit => referenceIdFieldCubit;

  TextFieldCubit get amountCubit => amountFieldCubit;

  SwitchCubit get isVerifiedCubit => isVerifiedSwitchCubit;

  DateTimeCubit get expenseDateCubit => expenseDateFieldCubit;

  EnumOptionCubit<ExpenseCategory> get expenseCategoryCubit =>
      expenseCategoryFieldCubit;

  EnumOptionCubit<PaymentMethod> get paymentMethodCubit =>
      paymentMethodFieldCubit;

  // ------- Value getters -------

  String? get receiptUrl => receiptUrlFieldCubit.state.imageUrl;
  XFile? get receiptUrlPickedFile => receiptUrlFieldCubit.state.pickedFile;

  String? get title => titleFieldCubit.state.value;

  String? get description => descriptionFieldCubit.state.value;

  String? get referenceId => referenceIdFieldCubit.state.value;

  double? get amount => amountFieldCubit.state.value?.toDouble();

  bool? get isVerified => isVerifiedSwitchCubit.state.value;

  DateTime? get expenseDate => expenseDateFieldCubit.state.value;

  ExpenseCategory? get expenseCategory =>
      expenseCategoryFieldCubit.state.selectedOption?.type;

  PaymentMethod? get paymentMethod =>
      paymentMethodFieldCubit.state.selectedOption?.type;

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
    receiptUrlFieldCubit.clear();

    titleFieldCubit.clear();

    descriptionFieldCubit.clear();

    referenceIdFieldCubit.clear();

    amountFieldCubit.clear();

    isVerifiedSwitchCubit.clear();

    expenseDateFieldCubit.clear();

    expenseCategoryFieldCubit.unSelectOption();

    paymentMethodFieldCubit.unSelectOption();

    debugPrint('ExpenseFormManager | clear |'
        '\n receiptUrlPickedFile: ${receiptUrlFieldCubit.state.pickedFile?.path}'
        '\n title: ${titleFieldCubit.state.value}'
        '\n description: ${descriptionFieldCubit.state.value}'
        '\n referenceId: ${referenceIdFieldCubit.state.value}'
        '\n amount: ${amountFieldCubit.state.value}'
        '\n isVerified: ${isVerifiedSwitchCubit.state.value}'
        '\n expenseDate: ${expenseDateFieldCubit.state.value}'
        '\n expenseCategory: ${expenseCategoryFieldCubit.state.selectedOption?.type?.name}'
        '\n paymentMethod: ${paymentMethodFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get ExpenseEntity from form -------
  ExpenseEntity? getExpenseEntity({
    String? expenseId,
    StaffEntity? recordedBy,
  }) {
    // Validation is only required if creating a new expense
    final bool isCreating = expenseId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ExpenseEntity(
      id: expenseId,
      receiptUrl: receiptUrl,
      title: title,
      description: description,
      referenceId: referenceId,
      amount: amount,
      isVerified: isVerified,
      expenseDate: expenseDate,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      recordedBy: recordedBy,
      expenseCategory: expenseCategory,
      paymentMethod: paymentMethod,
    );
  }
}
