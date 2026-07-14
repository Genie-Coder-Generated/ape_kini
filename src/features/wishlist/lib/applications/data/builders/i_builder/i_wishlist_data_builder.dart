import 'package:wishlist/applications/data/models/wishlist_delete_data.dart';
import 'package:wishlist/applications/data/models/wishlist_form_data.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';

abstract class IWishlistDataBuilder {
  /// Builds form data for saving or updating
  WishlistFormData? buildFormData({
    required WishlistEntity? wishlistEntity,
  });

  /// Builds delete request data
  WishlistDeleteData? buildDeleteData({
    required String? wishlistId,
  });
}
