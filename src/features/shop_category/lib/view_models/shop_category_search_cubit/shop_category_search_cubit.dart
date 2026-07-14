import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_category/shop_category.dart';
import 'package:shop_category/utils/search_shop_categories.dart';

part 'shop_category_search_state.dart';

class ShopCategorySearchCubit extends Cubit<ShopCategorySearchState> {
  ShopCategorySearchCubit({required this.shopCategoryListCubit})
      : super(ShopCategorySearchInitial());

  final ShopCategoryListCubit shopCategoryListCubit;

  Future<void> filterShopCategories(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint(
        'ShopCategorySearchCubit | filterShopCategories | query: $query');

    // Check if the ShopCategory list is available in the ShopCategoryListLoaded state
    if (shopCategoryListCubit.state is ShopCategoryListLoaded) {
      final List<ShopCategoryEntity> allShopCategories =
          (shopCategoryListCubit.state as ShopCategoryListLoaded)
              .shopCategoryList;

      // Perform the search
      final shopCategorySearchList = searchShopCategories(
          allShopCategories: allShopCategories, query: query);

      emit(ShopCategorySearchListLoaded(
          shopCategorySearchList: shopCategorySearchList));
    }
  }
}
