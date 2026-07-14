import 'package:flutter/material.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/views/widgets/favourite_shop_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class FavouriteShopDetailsListBuilder extends StatelessWidget {
  const FavouriteShopDetailsListBuilder(
      {super.key, required this.favouriteShops});

  final List<FavouriteShopEntity> favouriteShops;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<FavouriteShopEntity>(
      child: Column(
        children: favouriteShops
            .map((FavouriteShopEntity favouriteShop) =>
                FavouriteShopDetailsListItem(favouriteShop: favouriteShop))
            .toList(),
      ),
    );
  }
}
