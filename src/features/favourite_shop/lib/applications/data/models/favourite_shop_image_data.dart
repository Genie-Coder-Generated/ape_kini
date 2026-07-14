import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';

class FavouriteShopImageData extends Equatable {
  final String? favouriteShopId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const FavouriteShopImageData({
    this.favouriteShopId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [favouriteShopId, pickedFile, onProgress];
}
