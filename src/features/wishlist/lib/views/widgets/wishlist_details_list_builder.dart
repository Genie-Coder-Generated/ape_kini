import 'package:flutter/material.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/views/widgets/wishlist_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class WishlistDetailsListBuilder extends StatelessWidget {
  const WishlistDetailsListBuilder({super.key, required this.wishlists});

  final List<WishlistEntity> wishlists;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<WishlistEntity>(
      child: Column(
        children: wishlists
            .map((WishlistEntity wishlist) =>
                WishlistDetailsListItem(wishlist: wishlist))
            .toList(),
      ),
    );
  }
}
