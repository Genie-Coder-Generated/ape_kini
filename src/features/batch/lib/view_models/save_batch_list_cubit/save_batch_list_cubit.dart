import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:batch/batch.dart';
import 'package:batch/applications/managers/batch_data_manager.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:batch/applications/data/models/batch_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:product/view_models/product_selection_cubit/product_selection_cubit.dart';

// Batch save list item state
part 'save_batch_list_state.dart';

// Start Batch Save List Item Cubit from here
class SaveBatchListCubit extends Cubit<SaveBatchListState> {
  SaveBatchListCubit({
    required this.batchDataManager,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(SaveBatchListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  final BatchDataManager batchDataManager;

  Future<void> saveBatchs({required List<BatchEntity> batchs}) async {
    emit(BatchListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      emit(BatchSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var batchEntity in batchs) {
      emit(BatchSaving());

      final BatchFormData batchFormData = BatchFormData(
        batchEntity: batchEntity,
        shopId: shopId,
        productId: productId,
      );

      batchDataManager.saveBatchInfo(batchFormData: batchFormData);
    }

    emit(BatchListSaved());
  }
}
