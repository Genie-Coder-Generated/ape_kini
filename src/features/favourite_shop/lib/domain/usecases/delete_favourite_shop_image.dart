import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:favourite_shop/domain/repositories/i_repositories/i_favourite_shop_image_repository.dart';

class DeleteFavouriteShopImage extends IEitherUseCase<bool, String> {
  final IFavouriteShopImageRepository _iFavouriteShopImageRepository;

  DeleteFavouriteShopImage(this._iFavouriteShopImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iFavouriteShopImageRepository.deleteFavouriteShopImage(params);
}
