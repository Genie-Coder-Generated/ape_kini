import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:shop_profile/applications/data/models/shop_profile_image_data.dart';

abstract class IShopProfileImageRepository {
  Future<Either<IFailure, String>> uploadShopProfileImage(
      ShopProfileImageData shopProfileImageData);
  Future<Either<IFailure, bool>> deleteShopProfileImage(String imgUrl);
}
