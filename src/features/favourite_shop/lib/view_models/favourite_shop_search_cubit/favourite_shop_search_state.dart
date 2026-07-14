part of 'favourite_shop_search_cubit.dart';

abstract class FavouriteShopSearchState extends Equatable {
  const FavouriteShopSearchState();
}

class FavouriteShopSearchInitial extends FavouriteShopSearchState {
  @override
  List<Object> get props => [];
}

class FavouriteShopSearchListLoaded extends FavouriteShopSearchState {
  final List<FavouriteShopEntity> favouriteShopSearchList;

  const FavouriteShopSearchListLoaded({required this.favouriteShopSearchList});

  @override
  List<Object> get props => [favouriteShopSearchList];
}
