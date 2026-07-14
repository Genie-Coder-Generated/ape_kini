import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:shop_profile/applications/data/models/shop_profile_form_data.dart';
import 'package:shop_profile/applications/data/models/shop_profile_delete_data.dart';
import 'package:shop_profile/applications/data/models/shop_profile_list_query.dart';
import 'package:shop_profile/applications/data/models/shop_profile_query.dart';

import '../../entities/shop_profile_entity.dart';

abstract class IShopProfileRepository {
  Future<Either<IFailure, String>> saveShopProfile(
      ShopProfileFormData shopProfileFormData);
  Future<Either<IFailure, bool>> updateShopProfile(
      ShopProfileFormData shopProfileFormData);
  Future<Either<IFailure, bool>> deleteShopProfile(
      ShopProfileDeleteData shopProfileDeleteData);
  Future<Either<IFailure, ShopProfileEntity>> getShopProfile(
      ShopProfileQuery shopProfileQuery);

  Option<Stream<List<ShopProfileEntity>>> getStreamAllShopProfiles(
      ShopProfileListQuery shopProfileListQuery);
}
