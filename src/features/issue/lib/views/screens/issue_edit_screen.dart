import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:issue/view_models/edit_issue_cubit/edit_issue_cubit.dart';
import 'package:issue/view_models/issue_selection_cubit/issue_selection_cubit.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:issue/views/widgets/issue_edit_form.dart';

class IssueEditScreen extends StatelessWidget {
  const IssueEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IssueSelectionCubit, IssueSelectionState>(
      builder: (context, state) {
        final IssueEntity? issue = _getSelectedIssue(state);

        return WidgetInitializer<IssueEntity?>(
          args: issue,
          onInit: (entity) => context.read<EditIssueCubit>().initialize(entity),
          // Issue Edit Form to Add or Update Issue Info
          child: IssueEditForm(issue: issue),
        );
      },
    );
  }

  IssueEntity? _getSelectedIssue(IssueSelectionState state) {
    return state is IssueSelected ? state.issueEntity : null;
  }
}
