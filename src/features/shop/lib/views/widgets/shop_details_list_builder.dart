import 'package:flutter/material.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:shop/views/widgets/shop_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ShopDetailsListBuilder extends StatelessWidget {
  const ShopDetailsListBuilder({super.key, required this.shops});

  final List<ShopEntity> shops;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ShopEntity>(
      child: Column(
        children: shops
            .map((ShopEntity shop) => ShopDetailsListItem(shop: shop))
            .toList(),
      ),
    );
  }
}
