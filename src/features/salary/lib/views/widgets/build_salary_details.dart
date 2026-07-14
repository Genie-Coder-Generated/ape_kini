import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:salary/view_models/salary_selection_cubit/salary_selection_cubit.dart';
import 'package:salary/view_models/edit_salary_cubit/edit_salary_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:salary/constants/salary_txt_const.dart';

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

class BuildSalaryDetails extends StatelessWidget {
  const BuildSalaryDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SalarySelectionCubit, SalarySelectionState>(
      builder: (context, state) {
        if (state is SalarySelected) {
          final SalaryEntity salary = state.salaryEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Salary TotalSalary Info -------
              Text(salary.totalSalary.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Salary SalaryMonth Info -------
              Text(salary.salaryMonth ?? 'No salaryMonth Available',
                  style: AppTextStyles.titleLarge),

              // ----- Salary BaseSalary Info -------
              Text(salary.baseSalary.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Salary Bonus Info -------
              Text(salary.bonus.toString(), style: AppTextStyles.titleLarge),

              // ----- Salary Deduction Info -------
              Text(salary.deduction.toString(),
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No salary selected.');
        }
      },
    );
  }
}
