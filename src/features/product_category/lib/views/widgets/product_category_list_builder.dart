import 'package:flutter/material.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:product_category/views/widgets/product_category_list_item.dart';

class ProductCategoryListBuilder extends StatelessWidget {
  const ProductCategoryListBuilder(
      {super.key, required this.productCategories});

  final List<ProductCategoryEntity> productCategories;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ProductCategoryEntity>(
      listData: productCategories,
      child: (ProductCategoryEntity productCategory) =>
          ProductCategoryListItem(productCategory: productCategory),
    );
  }
}
