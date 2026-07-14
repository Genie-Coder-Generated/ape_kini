import 'package:flutter/material.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:delivery_address/views/widgets/delivery_address_list_item.dart';

class DeliveryAddressListBuilder extends StatelessWidget {
  const DeliveryAddressListBuilder({super.key, required this.deliveryAddresss});

  final List<DeliveryAddressEntity> deliveryAddresss;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<DeliveryAddressEntity>(
      listData: deliveryAddresss,
      child: (DeliveryAddressEntity deliveryAddress) =>
          DeliveryAddressListItem(deliveryAddress: deliveryAddress),
    );
  }
}
