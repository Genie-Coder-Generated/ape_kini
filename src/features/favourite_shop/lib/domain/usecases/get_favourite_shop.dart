import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/domain/repositories/i_repositories/i_favourite_shop_repository.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_query.dart';

class GetFavouriteShop
    implements IEitherUseCase<FavouriteShopEntity, FavouriteShopQuery> {
  final IFavouriteShopRepository _iFavouriteShopRepository;

  GetFavouriteShop(this._iFavouriteShopRepository);

  @override
  Future<Either<IFailure, FavouriteShopEntity>> call(
          FavouriteShopQuery params) async =>
      _iFavouriteShopRepository.getFavouriteShop(params);
}
