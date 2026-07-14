import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:salary/views/widgets/create_salary_float_btn.dart';

import 'package:salary/views/widgets/salary_app_bar.dart';

import 'package:salary/views/widgets/salary_list_loader.dart';

class SalaryScreen extends StatelessWidget {
  const SalaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SalaryAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const SalaryListLoader(),
      ),
      floatingActionButton: const CreateSalaryFloatBtn(),
    );
  }
}
