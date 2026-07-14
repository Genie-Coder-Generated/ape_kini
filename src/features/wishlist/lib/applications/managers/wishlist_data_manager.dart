import 'package:wishlist/applications/data/models/wishlist_delete_data.dart';
import 'package:wishlist/applications/data/models/wishlist_form_data.dart';
import 'package:wishlist/constants/wishlist_txt_const.dart';
import 'package:wishlist/domain/usecases/delete_wishlist.dart';
import 'package:wishlist/domain/usecases/save_wishlist.dart';
import 'package:wishlist/domain/usecases/update_wishlist.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class WishlistDataManager {
  final SaveWishlist saveWishlist;
  final UpdateWishlist updateWishlist;
  final DeleteWishlist deleteWishlist;

  WishlistDataManager({
    required this.saveWishlist,
    required this.updateWishlist,
    required this.deleteWishlist,
  });

  Future<String?> saveWishlistInfo({
    required WishlistFormData wishlistFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveWishlist(
      wishlistFormData,
    );

    return eitherResponse.handleReport(
      successMsg: WishlistTxtConst.wishlistSavedSuccessfully,
    );
  }

  Future<void> updateWishlistInfo({
    required WishlistFormData wishlistFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateWishlist(
      wishlistFormData,
    );

    eitherResponse.handleReport(
      successMsg: WishlistTxtConst.wishlistUpdatedSuccessfully,
    );
  }

  Future<void> deleteWishlistInfo({
    required WishlistDeleteData wishlistDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteWishlist(
      wishlistDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: WishlistTxtConst.wishlistDeletedSuccessfully,
    );
  }
}
