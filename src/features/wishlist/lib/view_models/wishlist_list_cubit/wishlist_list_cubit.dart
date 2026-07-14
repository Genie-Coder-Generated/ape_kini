import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/applications/data/models/wishlist_list_query.dart';
import 'package:wishlist/wishlist.dart';

// ----- Wishlist List Cubit state ------
part 'wishlist_list_state.dart';

// Wishlist List Cubit
class WishlistListCubit extends Cubit<WishlistListState> {
  WishlistListCubit({required this.getStreamAllWishlists})
      : super(WishlistListInitial());

  final GetStreamAllWishlists getStreamAllWishlists;

  // -------- Load Stream Wishlist List --------
  void loadAllWishlists() {
    debugPrint('WishlistCubit | loadAllWishlists | ');
    getStreamAllWishlists.loadStreamData(
      params: WishlistListQuery(),
      onLoading: () => emit(WishlistListLoading()),
      onEmpty: () => emit(WishlistListEmpty()),
      onSuccess: (wishlistList) =>
          emit(WishlistListLoaded(wishlistList: wishlistList)),
      onFailed: (message) => emit(WishlistListLoadingFailed(message: message)),
    );
  }
}
