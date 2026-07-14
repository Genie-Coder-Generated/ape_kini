import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/view_models/branch_list_cubit/branch_list_cubit.dart';
import 'package:branch/views/widgets/branch_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class BranchDetailsListLoader extends StatelessWidget {
  const BranchDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BranchListCubit, BranchListState>(
        bloc: context.read<BranchListCubit>()..loadAllBranchs(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is BranchListLoaded) {
            final List<BranchEntity> branchs = state.branchList;
            debugPrint('BranchList | branchs length: ${branchs.length}');

            return BranchDetailsListBuilder(branchs: branchs);
          } else if (state is BranchListLoading) {
            return const BuildLoading();
          } else if (state is BranchListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Branch Available.');
          }
        });
  }
}
