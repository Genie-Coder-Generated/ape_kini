import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/view_models/favourite_shop_selection_cubit/favourite_shop_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class FavouriteShopDetailsListItem extends StatelessWidget {
  const FavouriteShopDetailsListItem({
    super.key,
    required this.favouriteShop,
  });

  final FavouriteShopEntity favouriteShop;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<FavouriteShopSelectionCubit>()
          .selectFavouriteShop(favouriteShopEntity: favouriteShop),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              AppCircleAvatar(imageSource: favouriteShop.imgUrl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      favouriteShop.shopName ?? 'Shop Name',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      favouriteShop.shopCategory?.name ?? 'Name',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                favouriteShop.totalDue?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
