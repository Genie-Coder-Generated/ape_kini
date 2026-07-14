import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:date_time_converter/extensions/time_ago_extension.dart';

class BranchListItem extends StatelessWidget {
  const BranchListItem({
    super.key,
    required this.branch,
  });

  final BranchEntity branch;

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
              .read<BranchSelectionCubit>()
              .selectBranch(branchEntity: branch),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            branch.branchName ?? 'Branch Name',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            branch.branchCode ?? 'Branch Code',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            branch.createdAt?.toTimeAgo ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
