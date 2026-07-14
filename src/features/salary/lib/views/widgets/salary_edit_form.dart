import 'package:flutter/material.dart';
import 'package:salary/constants/salary_txt_const.dart';
import 'salary_text_field.dart';
import 'salary_form_submit_button.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:salary/view_models/edit_salary_cubit/edit_salary_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class SalaryEditForm extends StatelessWidget {
  const SalaryEditForm({super.key, this.salary});

  final SalaryEntity? salary;

  @override
  Widget build(BuildContext context) {
    final editSalaryCubit = context.read<EditSalaryCubit>();
    final formKey = editSalaryCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditSalaryCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editSalaryCubit.state.isUpdate || salary?.id != null
                  ? SalaryTxtConst.updateSalary
                  : SalaryTxtConst.newSalary,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Salary Total Salary input Field -------
            SalaryTextField(
              labelText: SalaryTxtConst.salaryTotalSalary,
              hintText: SalaryTxtConst.enterSalaryTotalSalary,
              fieldCubit: editSalaryCubit.totalSalaryFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Salary Salary Month input Field -------
            SalaryTextField(
              labelText: SalaryTxtConst.salarySalaryMonth,
              hintText: SalaryTxtConst.enterSalarySalaryMonth,
              fieldCubit: editSalaryCubit.salaryMonthFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Salary Base Salary input Field -------
            SalaryTextField(
              labelText: SalaryTxtConst.salaryBaseSalary,
              hintText: SalaryTxtConst.enterSalaryBaseSalary,
              fieldCubit: editSalaryCubit.baseSalaryFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Salary Bonus input Field -------
            SalaryTextField(
              labelText: SalaryTxtConst.salaryBonus,
              hintText: SalaryTxtConst.enterSalaryBonus,
              fieldCubit: editSalaryCubit.bonusFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Salary Deduction input Field -------
            SalaryTextField(
              labelText: SalaryTxtConst.salaryDeduction,
              hintText: SalaryTxtConst.enterSalaryDeduction,
              fieldCubit: editSalaryCubit.deductionFieldCubit,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 8),

            SalaryFormSubmitButton(salaryId: salary?.id),
          ],
        ),
      ),
    );
  }
}
