import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:salary/views/widgets/create_salary_float_btn.dart';

import 'package:salary/views/widgets/salary_details_app_bar.dart';

import 'package:salary/views/widgets/build_salary_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salary/view_models/salary_selection_cubit/salary_selection_cubit.dart';

class SalaryDetailsScreen extends StatelessWidget {
  const SalaryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<SalarySelectionCubit>().unSelectSalary(),
      child: Scaffold(
        appBar: const SalaryDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildSalaryDetails(),
        ),
        floatingActionButton: const CreateSalaryFloatBtn(),
      ),
    );
  }
}
