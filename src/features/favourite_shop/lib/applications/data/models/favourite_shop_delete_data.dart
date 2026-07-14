import 'package:equatable/equatable.dart';

class FavouriteShopDeleteData extends Equatable {
  final String favouriteShopId;

  final String? imgUrl;

  const FavouriteShopDeleteData({required this.favouriteShopId, this.imgUrl});

  @override
  List<Object?> get props => [favouriteShopId, imgUrl];
}
