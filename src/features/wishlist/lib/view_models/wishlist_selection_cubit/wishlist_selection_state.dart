part of 'wishlist_selection_cubit.dart';

abstract class WishlistSelectionState extends Equatable {
  const WishlistSelectionState();
}

class WishlistSelectInitial extends WishlistSelectionState {
  @override
  List<Object> get props => [];
}

class WishlistSelected extends WishlistSelectionState {
  final WishlistEntity wishlistEntity;

  const WishlistSelected(this.wishlistEntity);

  @override
  List<Object> get props => [wishlistEntity];
}

class WishlistUnSelect extends WishlistSelectionState {
  @override
  List<Object> get props => [];
}
