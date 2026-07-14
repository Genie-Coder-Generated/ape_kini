part of 'wishlist_list_cubit.dart';

abstract class WishlistListState extends Equatable {
  const WishlistListState();
}

class WishlistListInitial extends WishlistListState {
  @override
  List<Object> get props => [];
}

class WishlistListLoading extends WishlistListState {
  @override
  List<Object?> get props => [];
}

class WishlistListEmpty extends WishlistListState {
  @override
  List<Object> get props => [];
}

class WishlistListLoaded extends WishlistListState {
  final List<WishlistEntity> wishlistList;

  const WishlistListLoaded({required this.wishlistList});

  @override
  List<Object> get props => [wishlistList];
}

class WishlistListLoadingFailed extends WishlistListState {
  final String message;

  const WishlistListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
