import 'package:flutter/material.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:shop_category/views/widgets/shop_category_list_item.dart';

class ShopCategoryListBuilder extends StatelessWidget {
  const ShopCategoryListBuilder({super.key, required this.shopCategories});

  final List<ShopCategoryEntity> shopCategories;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ShopCategoryEntity>(
      listData: shopCategories,
      child: (ShopCategoryEntity shopCategory) =>
          ShopCategoryListItem(shopCategory: shopCategory),
    );
  }
}
