import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:revenue/revenue.dart';
import 'package:revenue/applications/managers/revenue_data_manager.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:revenue/applications/data/models/revenue_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

// Revenue save list item state
part 'save_revenue_list_state.dart';

// Start Revenue Save List Item Cubit from here
class SaveRevenueListCubit extends Cubit<SaveRevenueListState> {
  SaveRevenueListCubit({
    required this.revenueDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(SaveRevenueListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final RevenueDataManager revenueDataManager;

  Future<void> saveRevenues({required List<RevenueEntity> revenues}) async {
    emit(RevenueListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      emit(RevenueSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var revenueEntity in revenues) {
      emit(RevenueSaving());

      final RevenueFormData revenueFormData = RevenueFormData(
        revenueEntity: revenueEntity,
        shopId: shopId,
        branchId: branchId,
      );

      revenueDataManager.saveRevenueInfo(revenueFormData: revenueFormData);
    }

    emit(RevenueListSaved());
  }
}
