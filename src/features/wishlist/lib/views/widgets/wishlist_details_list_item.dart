import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/view_models/wishlist_selection_cubit/wishlist_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class WishlistDetailsListItem extends StatelessWidget {
  const WishlistDetailsListItem({
    super.key,
    required this.wishlist,
  });

  final WishlistEntity wishlist;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<WishlistSelectionCubit>()
          .selectWishlist(wishlistEntity: wishlist),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      wishlist.price?.toFormattedString() ?? '',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                wishlist.addedAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
