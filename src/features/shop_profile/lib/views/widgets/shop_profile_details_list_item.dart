import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:shop_profile/view_models/shop_profile_selection_cubit/shop_profile_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ShopProfileDetailsListItem extends StatelessWidget {
  const ShopProfileDetailsListItem({
    super.key,
    required this.shopProfile,
  });

  final ShopProfileEntity shopProfile;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<ShopProfileSelectionCubit>()
          .selectShopProfile(shopProfileEntity: shopProfile),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              AppCircleAvatar(imageSource: shopProfile.logoUrl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      shopProfile.shopName ?? 'Shop Name',
                      style: AppTextStyles.titleSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
