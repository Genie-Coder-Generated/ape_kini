import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:sell_transaction/sell_transaction.dart';
import 'package:sell_transaction/applications/managers/sell_transaction_data_manager.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

// SellTransaction save list item state
part 'save_sell_transaction_list_state.dart';

// Start SellTransaction Save List Item Cubit from here
class SaveSellTransactionListCubit extends Cubit<SaveSellTransactionListState> {
  SaveSellTransactionListCubit({
    required this.sellTransactionDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(SaveSellTransactionListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final SellTransactionDataManager sellTransactionDataManager;

  Future<void> saveSellTransactions(
      {required List<SellTransactionEntity> sellTransactions}) async {
    emit(SellTransactionListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      emit(
          SellTransactionSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var sellTransactionEntity in sellTransactions) {
      emit(SellTransactionSaving());

      final SellTransactionFormData sellTransactionFormData =
          SellTransactionFormData(
        sellTransactionEntity: sellTransactionEntity,
        shopId: shopId,
        branchId: branchId,
      );

      sellTransactionDataManager.saveSellTransactionInfo(
          sellTransactionFormData: sellTransactionFormData);
    }

    emit(SellTransactionListSaved());
  }
}
