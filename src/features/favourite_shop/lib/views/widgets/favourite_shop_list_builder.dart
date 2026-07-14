import 'package:flutter/material.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:favourite_shop/views/widgets/favourite_shop_list_item.dart';

class FavouriteShopListBuilder extends StatelessWidget {
  const FavouriteShopListBuilder({super.key, required this.favouriteShops});

  final List<FavouriteShopEntity> favouriteShops;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<FavouriteShopEntity>(
      listData: favouriteShops,
      child: (FavouriteShopEntity favouriteShop) =>
          FavouriteShopListItem(favouriteShop: favouriteShop),
    );
  }
}
