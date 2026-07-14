import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:shop_category/applications/data/models/shop_category_list_query.dart';
import 'package:shop_category/shop_category.dart';

// ----- ShopCategory List Cubit state ------
part 'shop_category_list_state.dart';

// ShopCategory List Cubit
class ShopCategoryListCubit extends Cubit<ShopCategoryListState> {
  ShopCategoryListCubit({required this.getAllShopCategories})
      : super(ShopCategoryListInitial());

  final GetAllShopCategories getAllShopCategories;

  // One Time Load ShopCategory List
  Future<void> loadAllShopCategories() async {
    debugPrint('ShopCategoryCubit | loadAllShopCategories | ');
    getAllShopCategories.loadFutureData(
      params: ShopCategoryListQuery(),
      onLoading: () => emit(ShopCategoryListLoading()),
      onEmpty: () => emit(ShopCategoryListEmpty()),
      onSuccess: (shopCategoryList) =>
          emit(ShopCategoryListLoaded(shopCategoryList: shopCategoryList)),
      onFailed: (message) =>
          emit(ShopCategoryListLoadingFailed(message: message)),
    );
  }
}
