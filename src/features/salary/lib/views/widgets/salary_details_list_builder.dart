import 'package:flutter/material.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:salary/views/widgets/salary_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class SalaryDetailsListBuilder extends StatelessWidget {
  const SalaryDetailsListBuilder({super.key, required this.salaries});

  final List<SalaryEntity> salaries;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<SalaryEntity>(
      child: Column(
        children: salaries
            .map((SalaryEntity salary) => SalaryDetailsListItem(salary: salary))
            .toList(),
      ),
    );
  }
}
