import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:salary/view_models/salary_selection_cubit/salary_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class SalaryListItem extends StatelessWidget {
  const SalaryListItem({
    super.key,
    required this.salary,
  });

  final SalaryEntity salary;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<SalarySelectionCubit>()
              .selectSalary(salaryEntity: salary),
          contentPadding: const EdgeInsets.all(16.0),
          subtitle: Text(
            salary.salaryMonth ?? 'Salary Month',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            salary.totalSalary?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
