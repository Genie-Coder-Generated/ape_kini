import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:branch/views/widgets/create_branch_float_btn.dart';

import 'package:branch/views/widgets/branch_details_app_bar.dart';

import 'package:branch/views/widgets/build_branch_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

class BranchDetailsScreen extends StatelessWidget {
  const BranchDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<BranchSelectionCubit>().unSelectBranch(),
      child: Scaffold(
        appBar: const BranchDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildBranchDetails(),
        ),
        floatingActionButton: const CreateBranchFloatBtn(),
      ),
    );
  }
}
