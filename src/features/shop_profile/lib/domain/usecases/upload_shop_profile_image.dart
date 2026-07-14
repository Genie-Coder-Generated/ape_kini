import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_profile/applications/data/models/shop_profile_image_data.dart';

import '../repositories/i_repositories/i_shop_profile_image_repository.dart';

class UploadShopProfileImage
    extends IEitherUseCase<String, ShopProfileImageData> {
  final IShopProfileImageRepository _iShopProfileImageRepository;

  UploadShopProfileImage(this._iShopProfileImageRepository);

  @override
  Future<Either<IFailure, String>> call(ShopProfileImageData params) async =>
      _iShopProfileImageRepository.uploadShopProfileImage(params);
}
