import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:batch_loss/applications/data/models/batch_loss_list_query.dart';
import 'package:batch_loss/batch_loss.dart';

// ----- BatchLoss List Cubit state ------
part 'batch_loss_list_state.dart';

// BatchLoss List Cubit
class BatchLossListCubit extends Cubit<BatchLossListState> {
  BatchLossListCubit(
      {required this.shopSelectionCubit,
      required this.branchSelectionCubit,
      required this.getAllBatchLosss})
      : super(BatchLossListInitial());

  final GetAllBatchLosss getAllBatchLosss;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  // One Time Load BatchLoss List
  Future<void> loadAllBatchLosss() async {
    String? shopId = getShopId();
    String? branchId = getBranchId();
    debugPrint('BatchLossCubit | loadAllBatchLosss | ');
    getAllBatchLosss.loadFutureData(
      params: BatchLossListQuery(
        shopId: shopId,
        branchId: branchId,
      ),
      onLoading: () => emit(BatchLossListLoading()),
      onEmpty: () => emit(BatchLossListEmpty()),
      onSuccess: (batchLossList) =>
          emit(BatchLossListLoaded(batchLossList: batchLossList)),
      onFailed: (message) => emit(BatchLossListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }

  String? getBranchId() {
    if (branchSelectionCubit.state is BranchSelected) {
      return (branchSelectionCubit.state as BranchSelected).branchEntity.id;
    }
    return null;
  }
}
