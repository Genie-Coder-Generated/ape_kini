import 'package:flutter/material.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:product_category/views/widgets/product_category_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ProductCategoryDetailsListBuilder extends StatelessWidget {
  const ProductCategoryDetailsListBuilder(
      {super.key, required this.productCategories});

  final List<ProductCategoryEntity> productCategories;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ProductCategoryEntity>(
      child: Column(
        children: productCategories
            .map((ProductCategoryEntity productCategory) =>
                ProductCategoryDetailsListItem(
                    productCategory: productCategory))
            .toList(),
      ),
    );
  }
}
