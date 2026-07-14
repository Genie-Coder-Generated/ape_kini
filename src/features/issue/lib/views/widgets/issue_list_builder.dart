import 'package:flutter/material.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:issue/views/widgets/issue_list_item.dart';

class IssueListBuilder extends StatelessWidget {
  const IssueListBuilder({super.key, required this.issues});

  final List<IssueEntity> issues;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<IssueEntity>(
      listData: issues,
      child: (IssueEntity issue) => IssueListItem(issue: issue),
    );
  }
}
