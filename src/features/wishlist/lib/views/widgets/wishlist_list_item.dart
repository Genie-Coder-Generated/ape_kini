import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/view_models/wishlist_selection_cubit/wishlist_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class WishlistListItem extends StatelessWidget {
  const WishlistListItem({
    super.key,
    required this.wishlist,
  });

  final WishlistEntity wishlist;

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
              .read<WishlistSelectionCubit>()
              .selectWishlist(wishlistEntity: wishlist),
          contentPadding: const EdgeInsets.all(16.0),
          subtitle: Text(
            wishlist.price?.toFormattedString() ?? '',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            wishlist.addedAt?.toTimeAgo ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
