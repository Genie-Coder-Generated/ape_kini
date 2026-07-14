import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:refund_transaction/refund_transaction.dart';
import 'package:refund_transaction/applications/managers/refund_transaction_data_manager.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

// RefundTransaction save list item state
part 'save_refund_transaction_list_state.dart';

// Start RefundTransaction Save List Item Cubit from here
class SaveRefundTransactionListCubit
    extends Cubit<SaveRefundTransactionListState> {
  SaveRefundTransactionListCubit({
    required this.refundTransactionDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(SaveRefundTransactionListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final RefundTransactionDataManager refundTransactionDataManager;

  Future<void> saveRefundTransactions(
      {required List<RefundTransactionEntity> refundTransactions}) async {
    emit(RefundTransactionListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      emit(RefundTransactionSubmissionFailed(
          message: 'Selection Data not Found'));
      return;
    }

    for (var refundTransactionEntity in refundTransactions) {
      emit(RefundTransactionSaving());

      final RefundTransactionFormData refundTransactionFormData =
          RefundTransactionFormData(
        refundTransactionEntity: refundTransactionEntity,
        shopId: shopId,
        branchId: branchId,
      );

      refundTransactionDataManager.saveRefundTransactionInfo(
          refundTransactionFormData: refundTransactionFormData);
    }

    emit(RefundTransactionListSaved());
  }
}
