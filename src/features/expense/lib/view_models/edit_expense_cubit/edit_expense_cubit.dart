import 'package:expense/data/enums/expense_category.dart';

import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:expense/applications/data/builders/i_builder/i_expense_data_builder.dart';
import 'package:expense/applications/data/models/expense_form_data.dart';
import 'package:expense/applications/managers/expense_data_manager.dart';
import 'package:expense/applications/managers/expense_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:expense/applications/managers/expense_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:expense/expense.dart';

import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';
import 'package:staff/extensions/staff_selection_extension.dart';

part 'edit_expense_state.dart';

class EditExpenseCubit extends Cubit<EditExpenseState> {
  EditExpenseCubit({
    required this.expenseFormManager,
    required this.expenseDataManager,
    required this.expenseDataBuilder,
    required this.expenseImageStateManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
    required this.recordedBySelectionCubit,
  }) : super(const EditExpenseState());

  // ------- Field declarations -------
  final ExpenseFormManager expenseFormManager;
  final ExpenseDataManager expenseDataManager;
  final IExpenseDataBuilder expenseDataBuilder;

  final ExpenseImageStateManager expenseImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final StaffSelectionCubit recordedBySelectionCubit;

  ImageFieldCubit get receiptUrlFieldCubit =>
      expenseFormManager.receiptUrlCubit;

  TextFieldCubit get titleFieldCubit => expenseFormManager.titleCubit;

  TextFieldCubit get descriptionFieldCubit =>
      expenseFormManager.descriptionCubit;

  TextFieldCubit get referenceIdFieldCubit =>
      expenseFormManager.referenceIdCubit;

  TextFieldCubit get amountFieldCubit => expenseFormManager.amountCubit;

  SwitchCubit get isVerifiedSwitchCubit => expenseFormManager.isVerifiedCubit;

  DateTimeCubit get expenseDateFieldCubit =>
      expenseFormManager.expenseDateCubit;

  TextFieldCubit get recordedByIdFieldCubit =>
      expenseFormManager.recordedByManager.idCubit;

  TextFieldCubit get recordedByNameFieldCubit =>
      expenseFormManager.recordedByManager.nameCubit;

  EnumOptionCubit<ExpenseCategory> get expenseCategoryNameFieldCubit =>
      expenseFormManager.expenseCategoryManager.nameCubit;

  EnumOptionCubit<PaymentMethod> get paymentMethodNameFieldCubit =>
      expenseFormManager.paymentMethodManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    expenseFormManager.clear();
    emit(const EditExpenseState());
  }

  void initialize(ExpenseEntity? expense) {
    final bool isUpdate = expense?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        expenseId: expense?.id,
        shopId: shopId,
        branchId: branchId,
      ),
    );

    if (!isUpdate || expense == null) return;

    titleFieldCubit.onChanged(expense.title);

    descriptionFieldCubit.onChanged(expense.description);

    referenceIdFieldCubit.onChanged(expense.referenceId);

    amountFieldCubit.onChanged(expense.amount?.toFormattedString());

    isVerifiedSwitchCubit.toggle(value: expense.isVerified);

    recordedByIdFieldCubit.onChanged(expense.recordedBy?.id);

    recordedByNameFieldCubit.onChanged(expense.recordedBy?.name);
  }

  // -------- Submit Expense Edit Form -------------
  void submitExpenseForm({String? expenseId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        expenseFormManager.validate(isCreating: expenseId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Expense Form validation failed')));
      return;
    }

    submit(expenseId: expenseId);
  }

  // ----- Save / Update the Expense Entity -------
  Future<void> submit({String? expenseId}) async {
    final ExpenseFormData? expenseFormData =
        _buildExpenseFormData(expenseId: expenseId);

    if (expenseFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Expense Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (expenseId == null) {
        expenseId = await expenseDataManager.saveExpenseInfo(
            expenseFormData: expenseFormData);
      } else {
        await expenseDataManager.updateExpenseInfo(
            expenseFormData: expenseFormData);
      }

      await expenseImageStateManager.uploadImage(
        expenseId: expenseId,
        shopId: state.shopId,
        branchId: state.branchId,
        pickedFile: expenseFormManager.receiptUrlPickedFile,
        cubit: receiptUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ExpenseFormData? _buildExpenseFormData({String? expenseId}) {
    final ExpenseEntity? expenseEntity = expenseFormManager.getExpenseEntity(
      expenseId: expenseId ?? state.expenseId,
      recordedBy: recordedBySelectionCubit.selectedStaff,
    );

    return expenseDataBuilder.buildFormData(
      expenseEntity: expenseEntity,
      shopId: state.shopId,
      branchId: state.branchId,
    );
  }
}
