import 'package:data_parser/data_parser.dart';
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

class ShopProfileListItem extends StatelessWidget {
  const ShopProfileListItem({
    super.key,
    required this.shopProfile,
  });

  final ShopProfileEntity shopProfile;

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
              .read<ShopProfileSelectionCubit>()
              .selectShopProfile(shopProfileEntity: shopProfile),
          contentPadding: const EdgeInsets.all(16.0),
          leading: AppCircleAvatar(imageSource: shopProfile.logoUrl),
          title: Text(
            shopProfile.shopName ?? 'Shop Name',
            style: AppTextStyles.titleSmall,
          ),
        ),
      ),
    );
  }
}
