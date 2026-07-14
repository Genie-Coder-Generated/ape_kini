import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:shop/shop.dart';
import 'package:shop/utils/search_shops.dart';

part 'shop_search_state.dart';

class ShopSearchCubit extends Cubit<ShopSearchState> {
  ShopSearchCubit({required this.shopListCubit}) : super(ShopSearchInitial());

  final ShopListCubit shopListCubit;

  Future<void> filterShops(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint('ShopSearchCubit | filterShops | query: $query');

    // Check if the Shop list is available in the ShopListLoaded state
    if (shopListCubit.state is ShopListLoaded) {
      final List<ShopEntity> allShops =
          (shopListCubit.state as ShopListLoaded).shopList;

      // Perform the search
      final shopSearchList = searchShops(allShops: allShops, query: query);

      emit(ShopSearchListLoaded(shopSearchList: shopSearchList));
    }
  }
}
