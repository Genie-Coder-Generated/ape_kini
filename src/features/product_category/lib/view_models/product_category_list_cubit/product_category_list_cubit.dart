import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:product_category/applications/data/models/product_category_list_query.dart';
import 'package:product_category/product_category.dart';

// ----- ProductCategory List Cubit state ------
part 'product_category_list_state.dart';

// ProductCategory List Cubit
class ProductCategoryListCubit extends Cubit<ProductCategoryListState> {
  ProductCategoryListCubit(
      {required this.shopCategorySelectionCubit,
      required this.getStreamAllProductCategories})
      : super(ProductCategoryListInitial());

  final GetStreamAllProductCategories getStreamAllProductCategories;

  final ShopCategorySelectionCubit shopCategorySelectionCubit;

  // -------- Load Stream ProductCategory List --------
  void loadAllProductCategories() {
    String? shopCategoryId = getShopCategoryId();
    debugPrint('ProductCategoryCubit | loadAllProductCategories | ');
    getStreamAllProductCategories.loadStreamData(
      params: ProductCategoryListQuery(
        shopCategoryId: shopCategoryId,
      ),
      onLoading: () => emit(ProductCategoryListLoading()),
      onEmpty: () => emit(ProductCategoryListEmpty()),
      onSuccess: (productCategoryList) => emit(
          ProductCategoryListLoaded(productCategoryList: productCategoryList)),
      onFailed: (message) =>
          emit(ProductCategoryListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopCategoryId() {
    if (shopCategorySelectionCubit.state is ShopCategorySelected) {
      return (shopCategorySelectionCubit.state as ShopCategorySelected)
          .shopCategoryEntity
          .id;
    }
    return null;
  }
}
