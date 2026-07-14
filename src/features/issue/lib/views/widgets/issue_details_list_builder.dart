import 'package:flutter/material.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:issue/views/widgets/issue_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class IssueDetailsListBuilder extends StatelessWidget {
  const IssueDetailsListBuilder({super.key, required this.issues});

  final List<IssueEntity> issues;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<IssueEntity>(
      child: Column(
        children: issues
            .map((IssueEntity issue) => IssueDetailsListItem(issue: issue))
            .toList(),
      ),
    );
  }
}
