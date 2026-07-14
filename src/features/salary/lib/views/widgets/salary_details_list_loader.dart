import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:salary/view_models/salary_list_cubit/salary_list_cubit.dart';
import 'package:salary/views/widgets/salary_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class SalaryDetailsListLoader extends StatelessWidget {
  const SalaryDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context.read<SalaryListCubit>().loadAllSalaries(),
      child: BlocBuilder<SalaryListCubit, SalaryListState>(
          bloc: context.read<SalaryListCubit>()..loadAllSalaries(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is SalaryListLoaded) {
              final List<SalaryEntity> salaries = state.salaryList;
              debugPrint('SalaryList | salaries length: ${salaries.length}');

              return SalaryDetailsListBuilder(salaries: salaries);
            } else if (state is SalaryListLoading) {
              return const BuildLoading();
            } else if (state is SalaryListLoadingFailed) {
              return ErrorMsgBuilder(title: state.message);
            } else {
              return const StateMessageBuilder(title: 'No Salary Available.');
            }
          }),
    );
  }
}
