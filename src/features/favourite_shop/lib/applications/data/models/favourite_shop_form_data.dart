import 'package:equatable/equatable.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';

import 'package:cross_file/cross_file.dart';

class FavouriteShopFormData extends Equatable {
  final FavouriteShopEntity favouriteShopEntity;

  final XFile? pickedFile;

  const FavouriteShopFormData({
    required this.favouriteShopEntity,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [favouriteShopEntity, pickedFile];
}
