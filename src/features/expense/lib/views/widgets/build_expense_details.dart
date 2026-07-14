import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:expense/view_models/expense_selection_cubit/expense_selection_cubit.dart';
import 'package:expense/view_models/edit_expense_cubit/edit_expense_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:expense/constants/expense_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'expense_image_picker.dart';

class BuildExpenseDetails extends StatelessWidget {
  const BuildExpenseDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpenseSelectionCubit, ExpenseSelectionState>(
      builder: (context, state) {
        if (state is ExpenseSelected) {
          final ExpenseEntity expense = state.expenseEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Expense ReceiptUrl -------
              if (expense.receiptUrl == null)
                ExpenseImagePicker(imgUrl: expense.receiptUrl),
              if (expense.receiptUrl != null)
                AppCircleAvatar(imageSource: expense.receiptUrl, radius: 100),

              // ----- Expense Title Info -------
              Text(expense.title ?? 'No title Available',
                  style: AppTextStyles.titleLarge),

              // ----- Expense Description Info -------
              Text(expense.description ?? 'No description Available',
                  style: AppTextStyles.titleLarge),

              // ----- Expense ReferenceId Info -------
              Text(expense.referenceId ?? 'No referenceId Available',
                  style: AppTextStyles.titleLarge),

              // ----- Expense Amount Info -------
              Text(expense.amount.toString(), style: AppTextStyles.titleLarge),

              // ----- Expense IsVerified Switch Button -------
              AppSwitchCard(
                title: ExpenseTxtConst.setExpenseIsVerified,
                activeTxt: ExpenseTxtConst.expenseIsVerified,
                disableTxt: ExpenseTxtConst.expenseNotIsVerified,
                onChanged: (bool isVerified) => context
                    .read<EditExpenseCubit>()
                    .isVerifiedSwitchCubit
                    .onChanged(isVerified),
                initSwitched: context
                    .read<EditExpenseCubit>()
                    .isVerifiedSwitchCubit
                    .state
                    .value,
              ),

              // ----- Expense ExpenseDate Date Time Picker -------
              // ---- todo! make ExpenseDatePicker widget
              AppDatePicker(
                cubit: context.read<EditExpenseCubit>().expenseDateFieldCubit,
                labelText: 'Select Expense Date',
                placeholderText: 'Tap to pick Expense Date',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No expense selected.');
        }
      },
    );
  }
}
