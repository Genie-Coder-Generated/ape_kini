part of 'favourite_shop_selection_cubit.dart';

abstract class FavouriteShopSelectionState extends Equatable {
  const FavouriteShopSelectionState();
}

class FavouriteShopSelectInitial extends FavouriteShopSelectionState {
  @override
  List<Object> get props => [];
}

class FavouriteShopSelected extends FavouriteShopSelectionState {
  final FavouriteShopEntity favouriteShopEntity;

  const FavouriteShopSelected(this.favouriteShopEntity);

  @override
  List<Object> get props => [favouriteShopEntity];
}

class FavouriteShopUnSelect extends FavouriteShopSelectionState {
  @override
  List<Object> get props => [];
}
