import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salary/assets/mock_data/fake_salary_data.dart';
import 'package:salary/view_models/save_salary_list_cubit/save_salary_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class SalaryListSaveRequestForm extends StatelessWidget {
  const SalaryListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveSalaryListCubit>()
            .saveSalaries(salaries: fakeSalaries),
      ),
    );
  }
}
