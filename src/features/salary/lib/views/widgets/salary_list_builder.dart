import 'package:flutter/material.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:salary/views/widgets/salary_list_item.dart';

class SalaryListBuilder extends StatelessWidget {
  const SalaryListBuilder({super.key, required this.salaries});

  final List<SalaryEntity> salaries;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<SalaryEntity>(
      listData: salaries,
      child: (SalaryEntity salary) => SalaryListItem(salary: salary),
    );
  }
}
