import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:selling_unit_revenue/selling_unit_revenue.dart';
import 'package:selling_unit_revenue/applications/managers/selling_unit_revenue_data_manager.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:product/view_models/product_selection_cubit/product_selection_cubit.dart';

// SellingUnitRevenue save list item state
part 'save_selling_unit_revenue_list_state.dart';

// Start SellingUnitRevenue Save List Item Cubit from here
class SaveSellingUnitRevenueListCubit
    extends Cubit<SaveSellingUnitRevenueListState> {
  SaveSellingUnitRevenueListCubit({
    required this.sellingUnitRevenueDataManager,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(SaveSellingUnitRevenueListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  final SellingUnitRevenueDataManager sellingUnitRevenueDataManager;

  Future<void> saveSellingUnitRevenues(
      {required List<SellingUnitRevenueEntity> sellingUnitRevenues}) async {
    emit(SellingUnitRevenueListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      emit(SellingUnitRevenueSubmissionFailed(
          message: 'Selection Data not Found'));
      return;
    }

    for (var sellingUnitRevenueEntity in sellingUnitRevenues) {
      emit(SellingUnitRevenueSaving());

      final SellingUnitRevenueFormData sellingUnitRevenueFormData =
          SellingUnitRevenueFormData(
        sellingUnitRevenueEntity: sellingUnitRevenueEntity,
        shopId: shopId,
        productId: productId,
      );

      sellingUnitRevenueDataManager.saveSellingUnitRevenueInfo(
          sellingUnitRevenueFormData: sellingUnitRevenueFormData);
    }

    emit(SellingUnitRevenueListSaved());
  }
}
