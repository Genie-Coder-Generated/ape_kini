import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:product_revenue/applications/data/models/product_revenue_list_query.dart';
import 'package:product_revenue/product_revenue.dart';

// ----- ProductRevenue List Cubit state ------
part 'product_revenue_list_state.dart';

// ProductRevenue List Cubit
class ProductRevenueListCubit extends Cubit<ProductRevenueListState> {
  ProductRevenueListCubit(
      {required this.shopSelectionCubit,
      required this.productSelectionCubit,
      required this.getAllProductRevenues})
      : super(ProductRevenueListInitial());

  final GetAllProductRevenues getAllProductRevenues;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  // One Time Load ProductRevenue List
  Future<void> loadAllProductRevenues() async {
    String? shopId = getShopId();
    String? productId = getProductId();
    debugPrint('ProductRevenueCubit | loadAllProductRevenues | ');
    getAllProductRevenues.loadFutureData(
      params: ProductRevenueListQuery(
        shopId: shopId,
        productId: productId,
      ),
      onLoading: () => emit(ProductRevenueListLoading()),
      onEmpty: () => emit(ProductRevenueListEmpty()),
      onSuccess: (productRevenueList) => emit(
          ProductRevenueListLoaded(productRevenueList: productRevenueList)),
      onFailed: (message) =>
          emit(ProductRevenueListLoadingFailed(message: message)),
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
