import 'package:shop_profile/data/models/shop_profile_model.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';

abstract class IShopProfileServiceFireStoreDataSource {
  Future<String?> saveShopProfile({
    required ShopProfileModel shopProfile,
  });

  Future<bool> updateShopProfile({
    required ShopProfileModel shopProfile,
  });

  Future<bool> deleteShopProfile({
    required String shopProfileId,
  });

  Future<ShopProfileEntity?> getShopProfile({
    required String shopProfileId,
  });

  Stream<List<ShopProfileEntity>>? getStreamAllShopProfiles();
}
