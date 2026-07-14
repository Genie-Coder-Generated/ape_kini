import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:wishlist/constants/wishlist_router_path_const.dart';

// Wishlist selection state class
part 'wishlist_selection_state.dart';

// Start Wishlist Selection Cubit from here
class WishlistSelectionCubit extends Cubit<WishlistSelectionState>
    implements Disposable {
  WishlistSelectionCubit() : super(WishlistSelectInitial());

  void selectWishlist({required WishlistEntity wishlistEntity}) {
    debugPrint(
        'SelectWishlistCubit | selectWishlist | ${wishlistEntity.toString()}');
    emit(WishlistSelected(wishlistEntity));
  }

  void unSelectWishlist() => emit(WishlistUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
