import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_list_query.dart';
import 'package:selling_unit_revenue/selling_unit_revenue.dart';

// ----- SellingUnitRevenue List Cubit state ------
part 'selling_unit_revenue_list_state.dart';

// SellingUnitRevenue List Cubit
class SellingUnitRevenueListCubit extends Cubit<SellingUnitRevenueListState> {
  SellingUnitRevenueListCubit(
      {required this.shopSelectionCubit,
      required this.productSelectionCubit,
      required this.getAllSellingUnitRevenues})
      : super(SellingUnitRevenueListInitial());

  final GetAllSellingUnitRevenues getAllSellingUnitRevenues;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  // One Time Load SellingUnitRevenue List
  Future<void> loadAllSellingUnitRevenues() async {
    String? shopId = getShopId();
    String? productId = getProductId();
    debugPrint('SellingUnitRevenueCubit | loadAllSellingUnitRevenues | ');
    getAllSellingUnitRevenues.loadFutureData(
      params: SellingUnitRevenueListQuery(
        shopId: shopId,
        productId: productId,
      ),
      onLoading: () => emit(SellingUnitRevenueListLoading()),
      onEmpty: () => emit(SellingUnitRevenueListEmpty()),
      onSuccess: (sellingUnitRevenueList) => emit(SellingUnitRevenueListLoaded(
          sellingUnitRevenueList: sellingUnitRevenueList)),
      onFailed: (message) =>
          emit(SellingUnitRevenueListLoadingFailed(message: message)),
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
