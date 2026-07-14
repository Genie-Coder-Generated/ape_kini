import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:product_sub_category/view_models/product_sub_category_selection_cubit/product_sub_category_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ProductSubCategoryListItem extends StatelessWidget {
  const ProductSubCategoryListItem({
    super.key,
    required this.productSubCategory,
  });

  final ProductSubCategoryEntity productSubCategory;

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
              .read<ProductSubCategorySelectionCubit>()
              .selectProductSubCategory(
                  productSubCategoryEntity: productSubCategory),
          contentPadding: const EdgeInsets.all(16.0),
          leading: AppCircleAvatar(imageSource: productSubCategory.image),
          title: Text(
            productSubCategory.name ?? 'Name',
            style: AppTextStyles.titleSmall,
          ),
        ),
      ),
    );
  }
}
