import 'package:wishlist/data/models/wishlist_model.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';

abstract class IWishlistServiceFireStoreDataSource {
  Future<String?> saveWishlist({
    required WishlistModel wishlist,
    required String userId,
  });

  Future<bool> updateWishlist({
    required WishlistModel wishlist,
    required String userId,
  });

  Future<bool> deleteWishlist({
    required String wishlistId,
    required String userId,
  });

  Future<WishlistEntity?> getWishlist({
    required String wishlistId,
    required String userId,
  });

  Stream<List<WishlistEntity>>? getStreamAllWishlists({
    required String userId,
  });
}
