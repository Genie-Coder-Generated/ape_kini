import 'package:flutter/material.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:product_sub_category/views/widgets/product_sub_category_list_item.dart';

class ProductSubCategoryListBuilder extends StatelessWidget {
  const ProductSubCategoryListBuilder(
      {super.key, required this.productSubCategories});

  final List<ProductSubCategoryEntity> productSubCategories;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ProductSubCategoryEntity>(
      listData: productSubCategories,
      child: (ProductSubCategoryEntity productSubCategory) =>
          ProductSubCategoryListItem(productSubCategory: productSubCategory),
    );
  }
}
