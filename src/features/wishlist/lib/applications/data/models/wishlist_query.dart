import 'package:equatable/equatable.dart';

class WishlistQuery extends Equatable {
  final String? wishlistId;

  const WishlistQuery({
    this.wishlistId,
  });

  @override
  List<Object?> get props => [
        wishlistId,
      ];
}
