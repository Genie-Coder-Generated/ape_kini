import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:batch/applications/data/models/batch_list_query.dart';
import 'package:batch/batch.dart';

// ----- Batch List Cubit state ------
part 'batch_list_state.dart';

// Batch List Cubit
class BatchListCubit extends Cubit<BatchListState> {
  BatchListCubit(
      {required this.shopSelectionCubit,
      required this.productSelectionCubit,
      required this.getAllBatchs})
      : super(BatchListInitial());

  final GetAllBatchs getAllBatchs;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  // One Time Load Batch List
  Future<void> loadAllBatchs() async {
    String? shopId = getShopId();
    String? productId = getProductId();
    debugPrint('BatchCubit | loadAllBatchs | ');
    getAllBatchs.loadFutureData(
      params: BatchListQuery(
        shopId: shopId,
        productId: productId,
      ),
      onLoading: () => emit(BatchListLoading()),
      onEmpty: () => emit(BatchListEmpty()),
      onSuccess: (batchList) => emit(BatchListLoaded(batchList: batchList)),
      onFailed: (message) => emit(BatchListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }

  String? getProductId() {
    if (productSelectionCubit.state is ProductSelected) {
      return (productSelectionCubit.state as ProductSelected).productEntity.id;
    }
    return null;
  }
}
