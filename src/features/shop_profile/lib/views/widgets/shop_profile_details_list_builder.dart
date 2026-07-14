import 'package:flutter/material.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:shop_profile/views/widgets/shop_profile_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ShopProfileDetailsListBuilder extends StatelessWidget {
  const ShopProfileDetailsListBuilder({super.key, required this.shopProfiles});

  final List<ShopProfileEntity> shopProfiles;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ShopProfileEntity>(
      child: Column(
        children: shopProfiles
            .map((ShopProfileEntity shopProfile) =>
                ShopProfileDetailsListItem(shopProfile: shopProfile))
            .toList(),
      ),
    );
  }
}
