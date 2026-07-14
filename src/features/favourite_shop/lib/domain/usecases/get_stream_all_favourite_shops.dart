import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/domain/repositories/i_repositories/i_favourite_shop_repository.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_list_query.dart';

class GetStreamAllFavouriteShops
    implements
        IOptionStreamUseCase<List<FavouriteShopEntity>,
            FavouriteShopListQuery> {
  final IFavouriteShopRepository _iFavouriteShopRepository;

  GetStreamAllFavouriteShops(this._iFavouriteShopRepository);

  @override
  Option<Stream<List<FavouriteShopEntity>>> call(
          FavouriteShopListQuery params) =>
      _iFavouriteShopRepository.getStreamAllFavouriteShops(params);
}
