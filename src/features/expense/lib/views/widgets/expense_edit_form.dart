import 'package:flutter/material.dart';
import 'package:expense/constants/expense_txt_const.dart';
import 'expense_text_field.dart';
import 'expense_form_submit_button.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:expense/view_models/edit_expense_cubit/edit_expense_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:expense/views/widgets/expense_image_picker.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class ExpenseEditForm extends StatelessWidget {
  const ExpenseEditForm({super.key, this.expense});

  final ExpenseEntity? expense;

  @override
  Widget build(BuildContext context) {
    final editExpenseCubit = context.read<EditExpenseCubit>();
    final formKey = editExpenseCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditExpenseCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editExpenseCubit.state.isUpdate || expense?.id != null
                  ? ExpenseTxtConst.updateExpense
                  : ExpenseTxtConst.newExpense,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Expense Receipt Url Picker -------
            ExpenseImagePicker(
              imgUrl: expense?.receiptUrl,
              onChanged: context
                  .read<EditExpenseCubit>()
                  .receiptUrlFieldCubit
                  .selectImage,
            ),

            // ----- Expense Title input Field -------
            ExpenseTextField(
              labelText: ExpenseTxtConst.expenseTitle,
              hintText: ExpenseTxtConst.enterExpenseTitle,
              fieldCubit: editExpenseCubit.titleFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Expense Description input Field -------
            ExpenseTextField(
              labelText: ExpenseTxtConst.expenseDescription,
              hintText: ExpenseTxtConst.enterExpenseDescription,
              fieldCubit: editExpenseCubit.descriptionFieldCubit,
            ),

            // ----- Expense Reference ID input Field -------
            ExpenseTextField(
              labelText: ExpenseTxtConst.expenseReferenceId,
              hintText: ExpenseTxtConst.enterExpenseReferenceId,
              fieldCubit: editExpenseCubit.referenceIdFieldCubit,
            ),

            // ----- Expense Amount input Field -------
            ExpenseTextField(
              labelText: ExpenseTxtConst.expenseAmount,
              hintText: ExpenseTxtConst.enterExpenseAmount,
              fieldCubit: editExpenseCubit.amountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Expense Is Verified Switch Button -------
            AppSwitchCard(
              title: ExpenseTxtConst.setExpenseIsVerified,
              activeTxt: ExpenseTxtConst.expenseIsVerified,
              disableTxt: ExpenseTxtConst.expenseNotIsVerified,
              onChanged: (bool value) => context
                  .read<EditExpenseCubit>()
                  .isVerifiedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditExpenseCubit>()
                  .isVerifiedSwitchCubit
                  .state
                  .value,
            ),

            // ----- Expense Expense Date Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditExpenseCubit>().expenseDateFieldCubit,
              labelText: 'Select Expense Date',
              placeholderText: 'Tap to pick Expense Date',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Expense Recorded By ID input Field -------
            ExpenseTextField(
              labelText: ExpenseTxtConst.expenseRecordedById,
              hintText: ExpenseTxtConst.enterExpenseRecordedById,
              fieldCubit: editExpenseCubit.recordedByIdFieldCubit,
            ),

            // ----- Expense Recorded By Name input Field -------
            ExpenseTextField(
              labelText: ExpenseTxtConst.expenseRecordedByName,
              hintText: ExpenseTxtConst.enterExpenseRecordedByName,
              fieldCubit: editExpenseCubit.recordedByNameFieldCubit,
            ),

            const SizedBox(height: 8),

            ExpenseFormSubmitButton(expenseId: expense?.id),
          ],
        ),
      ),
    );
  }
}
