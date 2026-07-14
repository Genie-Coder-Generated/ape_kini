import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/view_models/wishlist_selection_cubit/wishlist_selection_cubit.dart';

extension WishlistSelectionExtension on WishlistSelectionCubit {
  WishlistEntity? get selectedWishlist {
    final state = this.state;
    return state is WishlistSelected ? state.wishlistEntity : null;
  }
}
