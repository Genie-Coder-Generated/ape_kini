import 'package:shop/data/models/shop_model.dart';
import 'package:shop/domain/entities/shop_entity.dart';

abstract class IShopServiceFireStoreDataSource {
  Future<String?> saveShop({
    required ShopModel shop,
  });

  Future<bool> updateShop({
    required ShopModel shop,
  });

  Future<bool> deleteShop({
    required String shopId,
  });

  Future<ShopEntity?> getShop({
    required String shopId,
  });

  Future<List<ShopEntity>?> getAllShops();
}
