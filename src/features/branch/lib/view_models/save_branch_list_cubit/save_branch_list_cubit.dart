import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:branch/branch.dart';
import 'package:branch/applications/managers/branch_data_manager.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/applications/data/models/branch_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

// Branch save list item state
part 'save_branch_list_state.dart';

// Start Branch Save List Item Cubit from here
class SaveBranchListCubit extends Cubit<SaveBranchListState> {
  SaveBranchListCubit({
    required this.branchDataManager,
    required this.shopSelectionCubit,
  }) : super(SaveBranchListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchDataManager branchDataManager;

  Future<void> saveBranchs({required List<BranchEntity> branchs}) async {
    emit(BranchListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;

    if (shopId == null || shopId.isEmpty) {
      emit(BranchSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var branchEntity in branchs) {
      emit(BranchSaving());

      final BranchFormData branchFormData = BranchFormData(
        branchEntity: branchEntity,
        shopId: shopId,
      );

      branchDataManager.saveBranchInfo(branchFormData: branchFormData);
    }

    emit(BranchListSaved());
  }
}
