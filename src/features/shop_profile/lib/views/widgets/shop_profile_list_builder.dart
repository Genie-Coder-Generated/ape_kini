import 'package:flutter/material.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:shop_profile/views/widgets/shop_profile_list_item.dart';

class ShopProfileListBuilder extends StatelessWidget {
  const ShopProfileListBuilder({super.key, required this.shopProfiles});

  final List<ShopProfileEntity> shopProfiles;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ShopProfileEntity>(
      listData: shopProfiles,
      child: (ShopProfileEntity shopProfile) =>
          ShopProfileListItem(shopProfile: shopProfile),
    );
  }
}
