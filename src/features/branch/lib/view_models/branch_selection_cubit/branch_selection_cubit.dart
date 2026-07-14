import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:branch/constants/branch_router_path_const.dart';

// Branch selection state class
part 'branch_selection_state.dart';

// Start Branch Selection Cubit from here
class BranchSelectionCubit extends Cubit<BranchSelectionState>
    implements Disposable {
  BranchSelectionCubit() : super(BranchSelectInitial());

  void selectBranch({required BranchEntity branchEntity}) {
    debugPrint('SelectBranchCubit | selectBranch | ${branchEntity.toString()}');
    emit(BranchSelected(branchEntity));
  }

  void unSelectBranch() => emit(BranchUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
