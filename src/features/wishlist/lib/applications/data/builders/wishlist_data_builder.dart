import 'package:wishlist/applications/data/models/wishlist_delete_data.dart';
import 'package:wishlist/applications/data/models/wishlist_form_data.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';

import 'i_builder/i_wishlist_data_builder.dart';

class WishlistDataBuilder implements IWishlistDataBuilder {
  const WishlistDataBuilder();

  @override
  WishlistFormData? buildFormData({
    required WishlistEntity? wishlistEntity,
  }) {
    if (wishlistEntity == null) {
      return null;
    }

    return WishlistFormData(
      wishlistEntity: wishlistEntity,
    );
  }

  @override
  WishlistDeleteData? buildDeleteData({
    required String? wishlistId,
  }) {
    if (wishlistId == null) {
      return null;
    }

    return WishlistDeleteData(
      wishlistId: wishlistId,
    );
  }
}
