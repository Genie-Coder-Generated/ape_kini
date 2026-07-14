import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/view_models/favourite_shop_selection_cubit/favourite_shop_selection_cubit.dart';

extension FavouriteShopSelectionExtension on FavouriteShopSelectionCubit {
  FavouriteShopEntity? get selectedFavouriteShop {
    final state = this.state;
    return state is FavouriteShopSelected ? state.favouriteShopEntity : null;
  }
}
