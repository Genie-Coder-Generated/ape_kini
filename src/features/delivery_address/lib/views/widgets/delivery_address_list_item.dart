import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/view_models/delivery_address_selection_cubit/delivery_address_selection_cubit.dart';
import 'package:app_style/app_style.dart';

class DeliveryAddressListItem extends StatelessWidget {
  const DeliveryAddressListItem({
    super.key,
    required this.deliveryAddress,
  });

  final DeliveryAddressEntity deliveryAddress;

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
              .read<DeliveryAddressSelectionCubit>()
              .selectDeliveryAddress(deliveryAddressEntity: deliveryAddress),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            deliveryAddress.label ?? 'Label',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            deliveryAddress.address?.area ?? 'Area',
            style: AppTextStyles.subtitle,
          ),
        ),
      ),
    );
  }
}
