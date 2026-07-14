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

class SalaryDetailsListItem extends StatelessWidget {
  const SalaryDetailsListItem({
    super.key,
    required this.salary,
  });

  final SalaryEntity salary;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<SalarySelectionCubit>()
          .selectSalary(salaryEntity: salary),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      salary.salaryMonth ?? 'Salary Month',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                salary.totalSalary?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
