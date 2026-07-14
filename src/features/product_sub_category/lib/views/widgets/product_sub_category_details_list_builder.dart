import 'package:flutter/material.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:product_sub_category/views/widgets/product_sub_category_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ProductSubCategoryDetailsListBuilder extends StatelessWidget {
  const ProductSubCategoryDetailsListBuilder(
      {super.key, required this.productSubCategories});

  final List<ProductSubCategoryEntity> productSubCategories;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<
        ProductSubCategoryEntity>(
      child: Column(
        children: productSubCategories
            .map((ProductSubCategoryEntity productSubCategory) =>
                ProductSubCategoryDetailsListItem(
                    productSubCategory: productSubCategory))
            .toList(),
      ),
    );
  }
}
