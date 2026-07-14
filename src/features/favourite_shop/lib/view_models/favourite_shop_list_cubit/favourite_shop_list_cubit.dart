import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_list_query.dart';
import 'package:favourite_shop/favourite_shop.dart';

// ----- FavouriteShop List Cubit state ------
part 'favourite_shop_list_state.dart';

// FavouriteShop List Cubit
class FavouriteShopListCubit extends Cubit<FavouriteShopListState> {
  FavouriteShopListCubit({required this.getStreamAllFavouriteShops})
      : super(FavouriteShopListInitial());

  final GetStreamAllFavouriteShops getStreamAllFavouriteShops;

  // -------- Load Stream FavouriteShop List --------
  void loadAllFavouriteShops() {
    debugPrint('FavouriteShopCubit | loadAllFavouriteShops | ');
    getStreamAllFavouriteShops.loadStreamData(
      params: FavouriteShopListQuery(),
      onLoading: () => emit(FavouriteShopListLoading()),
      onEmpty: () => emit(FavouriteShopListEmpty()),
      onSuccess: (favouriteShopList) =>
          emit(FavouriteShopListLoaded(favouriteShopList: favouriteShopList)),
      onFailed: (message) =>
          emit(FavouriteShopListLoadingFailed(message: message)),
    );
  }
}
