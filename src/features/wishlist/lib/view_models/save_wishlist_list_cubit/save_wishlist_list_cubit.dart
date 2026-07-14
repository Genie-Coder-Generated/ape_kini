import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:wishlist/wishlist.dart';
import 'package:wishlist/applications/managers/wishlist_data_manager.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/applications/data/models/wishlist_form_data.dart';

// Wishlist save list item state
part 'save_wishlist_list_state.dart';

// Start Wishlist Save List Item Cubit from here
class SaveWishlistListCubit extends Cubit<SaveWishlistListState> {
  SaveWishlistListCubit({
    required this.wishlistDataManager,
  }) : super(SaveWishlistListInitial());

  final WishlistDataManager wishlistDataManager;

  Future<void> saveWishlists({required List<WishlistEntity> wishlists}) async {
    emit(WishlistListSaving());

    for (var wishlistEntity in wishlists) {
      emit(WishlistSaving());

      final WishlistFormData wishlistFormData = WishlistFormData(
        wishlistEntity: wishlistEntity,
      );

      wishlistDataManager.saveWishlistInfo(wishlistFormData: wishlistFormData);
    }

    emit(WishlistListSaved());
  }
}
