import 'package:equatable/equatable.dart';

class FavouriteShopQuery extends Equatable {
  final String? favouriteShopId;

  const FavouriteShopQuery({
    this.favouriteShopId,
  });

  @override
  List<Object?> get props => [
        favouriteShopId,
      ];
}
