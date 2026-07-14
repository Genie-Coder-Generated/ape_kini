import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:product/applications/data/models/product_list_query.dart';
import 'package:product/product.dart';

// ----- Product List Cubit state ------
part 'product_list_state.dart';

// Product List Cubit
class ProductListCubit extends Cubit<ProductListState> {
  ProductListCubit(
      {required this.shopSelectionCubit, required this.getStreamAllProducts})
      : super(ProductListInitial());

  final GetStreamAllProducts getStreamAllProducts;

  final ShopSelectionCubit shopSelectionCubit;

  // -------- Load Stream Product List --------
  void loadAllProducts() {
    String? shopId = getShopId();
    debugPrint('ProductCubit | loadAllProducts | ');
    getStreamAllProducts.loadStreamData(
      params: ProductListQuery(
        shopId: shopId,
      ),
      onLoading: () => emit(ProductListLoading()),
      onEmpty: () => emit(ProductListEmpty()),
      onSuccess: (productList) =>
          emit(ProductListLoaded(productList: productList)),
      onFailed: (message) => emit(ProductListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }
}
