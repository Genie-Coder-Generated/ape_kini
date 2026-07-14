import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/view_models/delivery_address_selection_cubit/delivery_address_selection_cubit.dart';
import 'package:app_style/app_style.dart';

class DeliveryAddressDetailsListItem extends StatelessWidget {
  const DeliveryAddressDetailsListItem({
    super.key,
    required this.deliveryAddress,
  });

  final DeliveryAddressEntity deliveryAddress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<DeliveryAddressSelectionCubit>()
          .selectDeliveryAddress(deliveryAddressEntity: deliveryAddress),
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
                      deliveryAddress.label ?? 'Label',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      deliveryAddress.address?.area ?? 'Area',
                      style: AppTextStyles.subtitle,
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
