import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:issue/views/widgets/create_issue_float_btn.dart';

import 'package:issue/views/widgets/issue_details_app_bar.dart';

import 'package:issue/views/widgets/build_issue_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:issue/view_models/issue_selection_cubit/issue_selection_cubit.dart';

class IssueDetailsScreen extends StatelessWidget {
  const IssueDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<IssueSelectionCubit>().unSelectIssue(),
      child: Scaffold(
        appBar: const IssueDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildIssueDetails(),
        ),
        floatingActionButton: const CreateIssueFloatBtn(),
      ),
    );
  }
}
