import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<ShopCategoryEntity> searchShopCategories({
  required List<ShopCategoryEntity> allShopCategories,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allShopCategories;
  }

  return allShopCategories.filter([
    (shopCategory) => shopCategory.id,
    (shopCategory) => shopCategory.imgUrl,
    (shopCategory) => shopCategory.name,
  ], query);
}
