import 'package:flutter/material.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:wishlist/views/widgets/wishlist_list_item.dart';

class WishlistListBuilder extends StatelessWidget {
  const WishlistListBuilder({super.key, required this.wishlists});

  final List<WishlistEntity> wishlists;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<WishlistEntity>(
      listData: wishlists,
      child: (WishlistEntity wishlist) => WishlistListItem(wishlist: wishlist),
    );
  }
}
