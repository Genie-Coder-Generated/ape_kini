import 'package:shop/domain/entities/shop_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<ShopEntity> searchShops({
  required List<ShopEntity> allShops,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allShops;
  }

  return allShops.filter([
    (shop) => shop.ownerId,
    (shop) => shop.id,
  ], query);
}
