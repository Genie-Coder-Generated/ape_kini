import 'package:flutter/material.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/views/widgets/branch_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class BranchDetailsListBuilder extends StatelessWidget {
  const BranchDetailsListBuilder({super.key, required this.branchs});

  final List<BranchEntity> branchs;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<BranchEntity>(
      child: Column(
        children: branchs
            .map((BranchEntity branch) => BranchDetailsListItem(branch: branch))
            .toList(),
      ),
    );
  }
}
