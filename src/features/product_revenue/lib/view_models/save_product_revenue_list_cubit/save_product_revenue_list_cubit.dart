import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:product_revenue/product_revenue.dart';
import 'package:product_revenue/applications/managers/product_revenue_data_manager.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:product_revenue/applications/data/models/product_revenue_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:product/view_models/product_selection_cubit/product_selection_cubit.dart';

// ProductRevenue save list item state
part 'save_product_revenue_list_state.dart';

// Start ProductRevenue Save List Item Cubit from here
class SaveProductRevenueListCubit extends Cubit<SaveProductRevenueListState> {
  SaveProductRevenueListCubit({
    required this.productRevenueDataManager,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(SaveProductRevenueListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  final ProductRevenueDataManager productRevenueDataManager;

  Future<void> saveProductRevenues(
      {required List<ProductRevenueEntity> productRevenues}) async {
    emit(ProductRevenueListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      emit(ProductRevenueSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var productRevenueEntity in productRevenues) {
      emit(ProductRevenueSaving());

      final ProductRevenueFormData productRevenueFormData =
          ProductRevenueFormData(
        productRevenueEntity: productRevenueEntity,
        shopId: shopId,
        productId: productId,
      );

      productRevenueDataManager.saveProductRevenueInfo(
          productRevenueFormData: productRevenueFormData);
    }

    emit(ProductRevenueListSaved());
  }
}
