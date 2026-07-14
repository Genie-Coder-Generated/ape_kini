import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_image_data.dart';

import '../repositories/i_repositories/i_favourite_shop_image_repository.dart';

class UploadFavouriteShopImage
    extends IEitherUseCase<String, FavouriteShopImageData> {
  final IFavouriteShopImageRepository _iFavouriteShopImageRepository;

  UploadFavouriteShopImage(this._iFavouriteShopImageRepository);

  @override
  Future<Either<IFailure, String>> call(FavouriteShopImageData params) async =>
      _iFavouriteShopImageRepository.uploadFavouriteShopImage(params);
}
