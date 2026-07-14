import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:branch/view_models/edit_branch_cubit/edit_branch_cubit.dart';
import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/views/widgets/branch_edit_form.dart';

class BranchEditScreen extends StatelessWidget {
  const BranchEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BranchSelectionCubit, BranchSelectionState>(
      builder: (context, state) {
        final BranchEntity? branch = _getSelectedBranch(state);

        return WidgetInitializer<BranchEntity?>(
          args: branch,
          onInit: (entity) =>
              context.read<EditBranchCubit>().initialize(entity),
          // Branch Edit Form to Add or Update Branch Info
          child: BranchEditForm(branch: branch),
        );
      },
    );
  }

  BranchEntity? _getSelectedBranch(BranchSelectionState state) {
    return state is BranchSelected ? state.branchEntity : null;
  }
}
