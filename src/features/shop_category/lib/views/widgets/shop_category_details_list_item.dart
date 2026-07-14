import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ShopCategoryDetailsListItem extends StatelessWidget {
  const ShopCategoryDetailsListItem({
    super.key,
    required this.shopCategory,
  });

  final ShopCategoryEntity shopCategory;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<ShopCategorySelectionCubit>()
          .selectShopCategory(shopCategoryEntity: shopCategory),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              AppCircleAvatar(imageSource: shopCategory.imgUrl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      shopCategory.name ?? 'Name',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      shopCategory.businessType?.name ?? 'Business Type',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                shopCategory.updatedAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
