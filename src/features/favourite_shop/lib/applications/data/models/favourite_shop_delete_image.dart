import 'package:equatable/equatable.dart';

class FavouriteShopDeleteImage extends Equatable {
  final String? favouriteShopId;

  final String? imgUrl;

  const FavouriteShopDeleteImage({this.favouriteShopId, this.imgUrl});

  @override
  List<Object?> get props => [favouriteShopId, imgUrl];
}
