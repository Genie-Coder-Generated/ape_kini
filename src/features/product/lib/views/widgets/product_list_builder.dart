import 'package:flutter/material.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:product/views/widgets/product_list_item.dart';

class ProductListBuilder extends StatelessWidget {
  const ProductListBuilder({super.key, required this.products});

  final List<ProductEntity> products;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ProductEntity>(
      listData: products,
      child: (ProductEntity product) => ProductListItem(product: product),
    );
  }
}
