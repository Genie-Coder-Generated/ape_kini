import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/view_models/delivery_item_selection_cubit/delivery_item_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';

class DeliveryItemDetailsListItem extends StatelessWidget {
  const DeliveryItemDetailsListItem({
    super.key,
    required this.deliveryItem,
  });

  final DeliveryItemEntity deliveryItem;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<DeliveryItemSelectionCubit>()
          .selectDeliveryItem(deliveryItemEntity: deliveryItem),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              AppCircleAvatar(imageSource: deliveryItem.product?.imgUrl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deliveryItem.product?.name ?? 'Name',
                      style: AppTextStyles.titleSmall,
                    ),
                  ],
                ),
              ),
              Text(
                deliveryItem.deliveredQty?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
