import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:favourite_shop/favourite_shop.dart';
import 'package:favourite_shop/applications/managers/favourite_shop_data_manager.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_form_data.dart';

// FavouriteShop save list item state
part 'save_favourite_shop_list_state.dart';

// Start FavouriteShop Save List Item Cubit from here
class SaveFavouriteShopListCubit extends Cubit<SaveFavouriteShopListState> {
  SaveFavouriteShopListCubit({
    required this.favouriteShopDataManager,
  }) : super(SaveFavouriteShopListInitial());

  final FavouriteShopDataManager favouriteShopDataManager;

  Future<void> saveFavouriteShops(
      {required List<FavouriteShopEntity> favouriteShops}) async {
    emit(FavouriteShopListSaving());

    for (var favouriteShopEntity in favouriteShops) {
      emit(FavouriteShopSaving());

      final FavouriteShopFormData favouriteShopFormData = FavouriteShopFormData(
        favouriteShopEntity: favouriteShopEntity,
      );

      favouriteShopDataManager.saveFavouriteShopInfo(
          favouriteShopFormData: favouriteShopFormData);
    }

    emit(FavouriteShopListSaved());
  }
}
