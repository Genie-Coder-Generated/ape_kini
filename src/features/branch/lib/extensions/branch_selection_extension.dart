import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

extension BranchSelectionExtension on BranchSelectionCubit {
  BranchEntity? get selectedBranch {
    final state = this.state;
    return state is BranchSelected ? state.branchEntity : null;
  }
}
