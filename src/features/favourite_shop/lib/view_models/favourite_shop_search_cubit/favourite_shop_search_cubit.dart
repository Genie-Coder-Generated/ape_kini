import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:favourite_shop/favourite_shop.dart';
import 'package:favourite_shop/utils/search_favourite_shops.dart';

part 'favourite_shop_search_state.dart';

class FavouriteShopSearchCubit extends Cubit<FavouriteShopSearchState> {
  FavouriteShopSearchCubit({required this.favouriteShopListCubit})
      : super(FavouriteShopSearchInitial());

  final FavouriteShopListCubit favouriteShopListCubit;

  Future<void> filterFavouriteShops(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint(
        'FavouriteShopSearchCubit | filterFavouriteShops | query: $query');

    // Check if the FavouriteShop list is available in the FavouriteShopListLoaded state
    if (favouriteShopListCubit.state is FavouriteShopListLoaded) {
      final List<FavouriteShopEntity> allFavouriteShops =
          (favouriteShopListCubit.state as FavouriteShopListLoaded)
              .favouriteShopList;

      // Perform the search
      final favouriteShopSearchList = searchFavouriteShops(
          allFavouriteShops: allFavouriteShops, query: query);

      emit(FavouriteShopSearchListLoaded(
          favouriteShopSearchList: favouriteShopSearchList));
    }
  }
}
