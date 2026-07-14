import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/view_models/favourite_shop_selection_cubit/favourite_shop_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class FavouriteShopListItem extends StatelessWidget {
  const FavouriteShopListItem({
    super.key,
    required this.favouriteShop,
  });

  final FavouriteShopEntity favouriteShop;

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
              .read<FavouriteShopSelectionCubit>()
              .selectFavouriteShop(favouriteShopEntity: favouriteShop),
          contentPadding: const EdgeInsets.all(16.0),
          leading: AppCircleAvatar(imageSource: favouriteShop.imgUrl),
          title: Text(
            favouriteShop.shopName ?? 'Shop Name',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            favouriteShop.shopCategory?.name ?? 'Name',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            favouriteShop.totalDue?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
