import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_category/applications/data/models/shop_category_image_data.dart';

import '../repositories/i_repositories/i_shop_category_image_repository.dart';

class UploadShopCategoryImage
    extends IEitherUseCase<String, ShopCategoryImageData> {
  final IShopCategoryImageRepository _iShopCategoryImageRepository;

  UploadShopCategoryImage(this._iShopCategoryImageRepository);

  @override
  Future<Either<IFailure, String>> call(ShopCategoryImageData params) async =>
      _iShopCategoryImageRepository.uploadShopCategoryImage(params);
}
