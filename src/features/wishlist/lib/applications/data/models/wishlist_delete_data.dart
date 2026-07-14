import 'package:equatable/equatable.dart';

class WishlistDeleteData extends Equatable {
  final String wishlistId;

  final String? imgUrl;

  const WishlistDeleteData({required this.wishlistId, this.imgUrl});

  @override
  List<Object?> get props => [wishlistId, imgUrl];
}
