import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:date_time_converter/extensions/time_ago_extension.dart';

class BranchDetailsListItem extends StatelessWidget {
  const BranchDetailsListItem({
    super.key,
    required this.branch,
  });

  final BranchEntity branch;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<BranchSelectionCubit>()
          .selectBranch(branchEntity: branch),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      branch.branchName ?? 'Branch Name',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      branch.branchCode ?? 'Branch Code',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                branch.createdAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
