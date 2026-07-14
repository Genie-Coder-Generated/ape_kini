import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:product/view_models/product_selection_cubit/product_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';

class ProductListItem extends StatelessWidget {
  const ProductListItem({
    super.key,
    required this.product,
  });

  final ProductEntity product;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<ProductSelectionCubit>()
              .selectProduct(productEntity: product),
          contentPadding: const EdgeInsets.all(16.0),
          leading: AppCircleAvatar(imageSource: product.imgUrl),
          title: Text(
            product.name ?? 'Name',
            style: AppTextStyles.titleSmall,
          ),
        ),
      ),
    );
  }
}
