import 'package:flutter/material.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:product/views/widgets/product_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ProductDetailsListBuilder extends StatelessWidget {
  const ProductDetailsListBuilder({super.key, required this.products});

  final List<ProductEntity> products;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ProductEntity>(
      child: Column(
        children: products
            .map((ProductEntity product) =>
                ProductDetailsListItem(product: product))
            .toList(),
      ),
    );
  }
}
