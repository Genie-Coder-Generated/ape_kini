import 'package:flutter/material.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:shop/views/widgets/shop_list_item.dart';

class ShopListBuilder extends StatelessWidget {
  const ShopListBuilder({super.key, required this.shops});

  final List<ShopEntity> shops;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ShopEntity>(
      listData: shops,
      child: (ShopEntity shop) => ShopListItem(shop: shop),
    );
  }
}
