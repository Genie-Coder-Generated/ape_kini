import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_list_query.dart';
import 'package:product_sub_category/product_sub_category.dart';

// ----- ProductSubCategory List Cubit state ------
part 'product_sub_category_list_state.dart';

// ProductSubCategory List Cubit
class ProductSubCategoryListCubit extends Cubit<ProductSubCategoryListState> {
  ProductSubCategoryListCubit(
      {required this.shopCategorySelectionCubit,
      required this.productCategorySelectionCubit,
      required this.getStreamAllProductSubCategories})
      : super(ProductSubCategoryListInitial());

  final GetStreamAllProductSubCategories getStreamAllProductSubCategories;

  final ShopCategorySelectionCubit shopCategorySelectionCubit;

  final ProductCategorySelectionCubit productCategorySelectionCubit;

  // -------- Load Stream ProductSubCategory List --------
  void loadAllProductSubCategories() {
    String? shopCategoryId = getShopCategoryId();
    String? productCategoryId = getProductCategoryId();
    debugPrint('ProductSubCategoryCubit | loadAllProductSubCategories | ');
    getStreamAllProductSubCategories.loadStreamData(
      params: ProductSubCategoryListQuery(
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      ),
      onLoading: () => emit(ProductSubCategoryListLoading()),
      onEmpty: () => emit(ProductSubCategoryListEmpty()),
      onSuccess: (productSubCategoryList) => emit(ProductSubCategoryListLoaded(
          productSubCategoryList: productSubCategoryList)),
      onFailed: (message) =>
          emit(ProductSubCategoryListLoadingFailed(message: message)),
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

  String? getProductCategoryId() {
    if (productCategorySelectionCubit.state is ProductCategorySelected) {
      return (productCategorySelectionCubit.state as ProductCategorySelected)
          .productCategoryEntity
          .id;
    }
    return null;
  }
}
