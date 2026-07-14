part of 'save_wishlist_list_cubit.dart';

abstract class SaveWishlistListState extends Equatable {
  const SaveWishlistListState();
}

class SaveWishlistListInitial extends SaveWishlistListState {
  @override
  List<Object> get props => [];
}

class WishlistSaving extends SaveWishlistListState {
  @override
  List<Object?> get props => [];
}

class WishlistSaved extends SaveWishlistListState {
  final String? wishlistId;

  const WishlistSaved({this.wishlistId});
  @override
  List<Object?> get props => [wishlistId];
}

class WishlistListSaving extends SaveWishlistListState {
  @override
  List<Object?> get props => [];
}

class WishlistListSaved extends SaveWishlistListState {
  @override
  List<Object?> get props => [];
}

class WishlistSavingFailed extends SaveWishlistListState {
  final String message;

  const WishlistSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class WishlistSubmissionFailed extends SaveWishlistListState {
  final String message;

  const WishlistSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
