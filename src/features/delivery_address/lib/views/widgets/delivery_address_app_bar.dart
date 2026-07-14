import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_address/constants/delivery_address_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:delivery_address/views/widgets/delivery_address_search_field.dart';

import 'delivery_address_app_bar_action_list.dart';

class DeliveryAddressAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const DeliveryAddressAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: DeliveryAddressTxtConst.deliveryAddresss,
      actions: deliveryAddressAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: DeliveryAddressSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
