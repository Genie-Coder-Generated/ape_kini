import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:wishlist/applications/data/models/wishlist_form_data.dart';
import 'package:wishlist/applications/data/models/wishlist_delete_data.dart';
import 'package:wishlist/applications/data/models/wishlist_list_query.dart';
import 'package:wishlist/applications/data/models/wishlist_query.dart';

import '../../entities/wishlist_entity.dart';

abstract class IWishlistRepository {
  Future<Either<IFailure, String>> saveWishlist(
      WishlistFormData wishlistFormData);
  Future<Either<IFailure, bool>> updateWishlist(
      WishlistFormData wishlistFormData);
  Future<Either<IFailure, bool>> deleteWishlist(
      WishlistDeleteData wishlistDeleteData);
  Future<Either<IFailure, WishlistEntity>> getWishlist(
      WishlistQuery wishlistQuery);

  Option<Stream<List<WishlistEntity>>> getStreamAllWishlists(
      WishlistListQuery wishlistListQuery);
}
