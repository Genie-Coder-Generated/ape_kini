part of 'save_favourite_shop_list_cubit.dart';

abstract class SaveFavouriteShopListState extends Equatable {
  const SaveFavouriteShopListState();
}

class SaveFavouriteShopListInitial extends SaveFavouriteShopListState {
  @override
  List<Object> get props => [];
}

class FavouriteShopSaving extends SaveFavouriteShopListState {
  @override
  List<Object?> get props => [];
}

class FavouriteShopSaved extends SaveFavouriteShopListState {
  final String? favouriteShopId;

  const FavouriteShopSaved({this.favouriteShopId});
  @override
  List<Object?> get props => [favouriteShopId];
}

class FavouriteShopListSaving extends SaveFavouriteShopListState {
  @override
  List<Object?> get props => [];
}

class FavouriteShopListSaved extends SaveFavouriteShopListState {
  @override
  List<Object?> get props => [];
}

class FavouriteShopSavingFailed extends SaveFavouriteShopListState {
  final String message;

  const FavouriteShopSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class FavouriteShopSubmissionFailed extends SaveFavouriteShopListState {
  final String message;

  const FavouriteShopSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
