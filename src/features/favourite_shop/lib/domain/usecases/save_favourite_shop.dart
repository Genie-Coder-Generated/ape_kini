import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_form_data.dart';
import 'package:favourite_shop/domain/repositories/i_repositories/i_favourite_shop_repository.dart';

class SaveFavouriteShop
    implements IEitherUseCase<String, FavouriteShopFormData> {
  final IFavouriteShopRepository _iFavouriteShopRepository;

  SaveFavouriteShop(this._iFavouriteShopRepository);

  @override
  Future<Either<IFailure, String>> call(FavouriteShopFormData params) async =>
      _iFavouriteShopRepository.saveFavouriteShop(params);
}
