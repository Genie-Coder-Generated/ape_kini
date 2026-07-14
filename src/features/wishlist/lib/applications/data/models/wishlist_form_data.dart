import 'package:equatable/equatable.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';

class WishlistFormData extends Equatable {
  final WishlistEntity wishlistEntity;

  const WishlistFormData({
    required this.wishlistEntity,
  });

  @override
  List<Object?> get props => [
        wishlistEntity,
      ];
}
