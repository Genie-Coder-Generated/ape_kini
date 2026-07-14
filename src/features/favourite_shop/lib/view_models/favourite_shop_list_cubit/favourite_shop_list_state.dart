part of 'favourite_shop_list_cubit.dart';

abstract class FavouriteShopListState extends Equatable {
  const FavouriteShopListState();
}

class FavouriteShopListInitial extends FavouriteShopListState {
  @override
  List<Object> get props => [];
}

class FavouriteShopListLoading extends FavouriteShopListState {
  @override
  List<Object?> get props => [];
}

class FavouriteShopListEmpty extends FavouriteShopListState {
  @override
  List<Object> get props => [];
}

class FavouriteShopListLoaded extends FavouriteShopListState {
  final List<FavouriteShopEntity> favouriteShopList;

  const FavouriteShopListLoaded({required this.favouriteShopList});

  @override
  List<Object> get props => [favouriteShopList];
}

class FavouriteShopListLoadingFailed extends FavouriteShopListState {
  final String message;

  const FavouriteShopListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
