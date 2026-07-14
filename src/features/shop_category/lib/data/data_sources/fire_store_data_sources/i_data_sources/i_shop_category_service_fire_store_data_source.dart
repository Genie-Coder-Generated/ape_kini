import 'package:shop_category/data/models/shop_category_model.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';

abstract class IShopCategoryServiceFireStoreDataSource {
  Future<String?> saveShopCategory({
    required ShopCategoryModel shopCategory,
  });

  Future<bool> updateShopCategory({
    required ShopCategoryModel shopCategory,
  });

  Future<bool> deleteShopCategory({
    required String shopCategoryId,
  });

  Future<ShopCategoryEntity?> getShopCategory({
    required String shopCategoryId,
  });

  Future<List<ShopCategoryEntity>?> getAllShopCategories();
}
