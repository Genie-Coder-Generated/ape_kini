import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:batch_loss/batch_loss.dart';
import 'package:batch_loss/applications/managers/batch_loss_data_manager.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:batch_loss/applications/data/models/batch_loss_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

// BatchLoss save list item state
part 'save_batch_loss_list_state.dart';

// Start BatchLoss Save List Item Cubit from here
class SaveBatchLossListCubit extends Cubit<SaveBatchLossListState> {
  SaveBatchLossListCubit({
    required this.batchLossDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(SaveBatchLossListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final BatchLossDataManager batchLossDataManager;

  Future<void> saveBatchLosss(
      {required List<BatchLossEntity> batchLosss}) async {
    emit(BatchLossListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      emit(BatchLossSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var batchLossEntity in batchLosss) {
      emit(BatchLossSaving());

      final BatchLossFormData batchLossFormData = BatchLossFormData(
        batchLossEntity: batchLossEntity,
        shopId: shopId,
        branchId: branchId,
      );

      batchLossDataManager.saveBatchLossInfo(
          batchLossFormData: batchLossFormData);
    }

    emit(BatchLossListSaved());
  }
}
