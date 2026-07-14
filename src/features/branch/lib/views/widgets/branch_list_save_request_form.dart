import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:branch/assets/mock_data/fake_branch_data.dart';
import 'package:branch/view_models/save_branch_list_cubit/save_branch_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class BranchListSaveRequestForm extends StatelessWidget {
  const BranchListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveBranchListCubit>()
            .saveBranchs(branchs: fakeBranchs),
      ),
    );
  }
}
