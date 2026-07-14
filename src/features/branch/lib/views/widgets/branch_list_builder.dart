import 'package:flutter/material.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:branch/views/widgets/branch_list_item.dart';

class BranchListBuilder extends StatelessWidget {
  const BranchListBuilder({super.key, required this.branchs});

  final List<BranchEntity> branchs;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<BranchEntity>(
      listData: branchs,
      child: (BranchEntity branch) => BranchListItem(branch: branch),
    );
  }
}
