import 'package:flutter/material.dart';
import 'package:issue/views/screens/issue_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:issue/view_models/edit_issue_cubit/edit_issue_cubit.dart';

class CreateIssueFloatBtn extends StatelessWidget {
  const CreateIssueFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createIssueHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const IssueEditScreen(),
        onWillPop: () => context.read<EditIssueCubit>().clear(),
      ).show(),
    );
  }
}
