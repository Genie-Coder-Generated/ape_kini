import 'package:flutter/material.dart';
import 'package:salary/views/widgets/salary_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class SalaryCreateActionBtn extends StatelessWidget {
  const SalaryCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake Salary List',
          child: const SalaryListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
