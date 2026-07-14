import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ShopCategoryListItem extends StatelessWidget {
  const ShopCategoryListItem({
    super.key,
    required this.shopCategory,
  });

  final ShopCategoryEntity shopCategory;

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
              .read<ShopCategorySelectionCubit>()
              .selectShopCategory(shopCategoryEntity: shopCategory),
          contentPadding: const EdgeInsets.all(16.0),
          leading: AppCircleAvatar(imageSource: shopCategory.imgUrl),
          title: Text(
            shopCategory.name ?? 'Name',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            shopCategory.businessType?.name ?? 'Business Type',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            shopCategory.updatedAt?.toTimeAgo ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
