import 'package:flutter/material.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:shop_category/views/widgets/shop_category_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ShopCategoryDetailsListBuilder extends StatelessWidget {
  const ShopCategoryDetailsListBuilder(
      {super.key, required this.shopCategories});

  final List<ShopCategoryEntity> shopCategories;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ShopCategoryEntity>(
      child: Column(
        children: shopCategories
            .map((ShopCategoryEntity shopCategory) =>
                ShopCategoryDetailsListItem(shopCategory: shopCategory))
            .toList(),
      ),
    );
  }
}
