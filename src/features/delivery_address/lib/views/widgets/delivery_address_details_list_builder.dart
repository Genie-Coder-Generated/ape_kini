import 'package:flutter/material.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/views/widgets/delivery_address_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class DeliveryAddressDetailsListBuilder extends StatelessWidget {
  const DeliveryAddressDetailsListBuilder(
      {super.key, required this.deliveryAddresss});

  final List<DeliveryAddressEntity> deliveryAddresss;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<DeliveryAddressEntity>(
      child: Column(
        children: deliveryAddresss
            .map((DeliveryAddressEntity deliveryAddress) =>
                DeliveryAddressDetailsListItem(
                    deliveryAddress: deliveryAddress))
            .toList(),
      ),
    );
  }
}
