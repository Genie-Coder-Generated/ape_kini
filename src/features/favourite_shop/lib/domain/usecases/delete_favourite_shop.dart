import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_delete_data.dart';
import 'package:favourite_shop/domain/repositories/i_repositories/i_favourite_shop_repository.dart';

class DeleteFavouriteShop
    implements IEitherUseCase<bool, FavouriteShopDeleteData> {
  final IFavouriteShopRepository _iFavouriteShopRepository;

  DeleteFavouriteShop(this._iFavouriteShopRepository);

  @override
  Future<Either<IFailure, bool>> call(FavouriteShopDeleteData params) async =>
      _iFavouriteShopRepository.deleteFavouriteShop(params);
}
