import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';
import 'package:branch/view_models/edit_branch_cubit/edit_branch_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:branch/constants/branch_txt_const.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildBranchDetails extends StatelessWidget {
  const BuildBranchDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BranchSelectionCubit, BranchSelectionState>(
      builder: (context, state) {
        if (state is BranchSelected) {
          final BranchEntity branch = state.branchEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Branch BranchName Info -------
              Text(branch.branchName ?? 'No branchName Available',
                  style: AppTextStyles.titleLarge),

              // ----- Branch BranchCode Info -------
              Text(branch.branchCode ?? 'No branchCode Available',
                  style: AppTextStyles.titleLarge),

              // ----- Branch IsMainBranch Switch Button -------
              AppSwitchCard(
                title: BranchTxtConst.setBranchIsMainBranch,
                activeTxt: BranchTxtConst.branchIsMainBranch,
                disableTxt: BranchTxtConst.branchNotIsMainBranch,
                onChanged: (bool isMainBranch) => context
                    .read<EditBranchCubit>()
                    .isMainBranchSwitchCubit
                    .onChanged(isMainBranch),
                initSwitched: context
                    .read<EditBranchCubit>()
                    .isMainBranchSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No branch selected.');
        }
      },
    );
  }
}
