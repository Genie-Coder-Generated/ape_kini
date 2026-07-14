import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:delivery_address/constants/delivery_address_txt_const.dart';

import 'delivery_address_details_app_bar_action_list.dart';

class DeliveryAddressDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const DeliveryAddressDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: DeliveryAddressTxtConst.deliveryAddressDetails,
      actions: deliveryAddressDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
