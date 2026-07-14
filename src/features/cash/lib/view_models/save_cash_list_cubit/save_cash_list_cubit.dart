import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:cash/cash.dart';
import 'package:cash/applications/managers/cash_data_manager.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:cash/applications/data/models/cash_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

// Cash save list item state
part 'save_cash_list_state.dart';

// Start Cash Save List Item Cubit from here
class SaveCashListCubit extends Cubit<SaveCashListState> {
  SaveCashListCubit({
    required this.cashDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(SaveCashListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final CashDataManager cashDataManager;

  Future<void> saveCashs({required List<CashEntity> cashs}) async {
    emit(CashListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      emit(CashSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var cashEntity in cashs) {
      emit(CashSaving());

      final CashFormData cashFormData = CashFormData(
        cashEntity: cashEntity,
        shopId: shopId,
        branchId: branchId,
      );

      cashDataManager.saveCashInfo(cashFormData: cashFormData);
    }

    emit(CashListSaved());
  }
}
