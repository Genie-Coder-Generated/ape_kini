import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:favourite_shop/constants/favourite_shop_router_path_const.dart';

// FavouriteShop selection state class
part 'favourite_shop_selection_state.dart';

// Start FavouriteShop Selection Cubit from here
class FavouriteShopSelectionCubit extends Cubit<FavouriteShopSelectionState>
    implements Disposable {
  FavouriteShopSelectionCubit() : super(FavouriteShopSelectInitial());

  void selectFavouriteShop({required FavouriteShopEntity favouriteShopEntity}) {
    debugPrint(
        'SelectFavouriteShopCubit | selectFavouriteShop | ${favouriteShopEntity.toString()}');
    emit(FavouriteShopSelected(favouriteShopEntity));
  }

  void unSelectFavouriteShop() => emit(FavouriteShopUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
