import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:issue/view_models/issue_list_cubit/issue_list_cubit.dart';
import 'package:issue/views/widgets/issue_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class IssueDetailsListLoader extends StatelessWidget {
  const IssueDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IssueListCubit, IssueListState>(
        bloc: context.read<IssueListCubit>()..loadAllIssues(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is IssueListLoaded) {
            final List<IssueEntity> issues = state.issueList;
            debugPrint('IssueList | issues length: ${issues.length}');

            return IssueDetailsListBuilder(issues: issues);
          } else if (state is IssueListLoading) {
            return const BuildLoading();
          } else if (state is IssueListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Issue Available.');
          }
        });
  }
}
