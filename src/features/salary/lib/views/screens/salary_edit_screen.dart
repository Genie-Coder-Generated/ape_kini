import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salary/view_models/edit_salary_cubit/edit_salary_cubit.dart';
import 'package:salary/view_models/salary_selection_cubit/salary_selection_cubit.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:salary/views/widgets/salary_edit_form.dart';

class SalaryEditScreen extends StatelessWidget {
  const SalaryEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SalarySelectionCubit, SalarySelectionState>(
      builder: (context, state) {
        final SalaryEntity? salary = _getSelectedSalary(state);

        return WidgetInitializer<SalaryEntity?>(
          args: salary,
          onInit: (entity) =>
              context.read<EditSalaryCubit>().initialize(entity),
          // Salary Edit Form to Add or Update Salary Info
          child: SalaryEditForm(salary: salary),
        );
      },
    );
  }

  SalaryEntity? _getSelectedSalary(SalarySelectionState state) {
    return state is SalarySelected ? state.salaryEntity : null;
  }
}
