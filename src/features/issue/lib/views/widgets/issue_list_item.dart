import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:issue/view_models/issue_selection_cubit/issue_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class IssueListItem extends StatelessWidget {
  const IssueListItem({
    super.key,
    required this.issue,
  });

  final IssueEntity issue;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<IssueSelectionCubit>()
              .selectIssue(issueEntity: issue),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            issue.issueType?.name ?? 'Issue Type',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            issue.priority?.name ?? 'Priority',
            style: AppTextStyles.subtitle,
          ),
        ),
      ),
    );
  }
}
