import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/view_models/delivery_item_selection_cubit/delivery_item_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';

class DeliveryItemListItem extends StatelessWidget {
  const DeliveryItemListItem({
    super.key,
    required this.deliveryItem,
  });

  final DeliveryItemEntity deliveryItem;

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
              .read<DeliveryItemSelectionCubit>()
              .selectDeliveryItem(deliveryItemEntity: deliveryItem),
          contentPadding: const EdgeInsets.all(16.0),
          leading: AppCircleAvatar(imageSource: deliveryItem.product?.imgUrl),
          title: Text(
            deliveryItem.product?.name ?? 'Name',
            style: AppTextStyles.titleSmall,
          ),
          trailing: Text(
            deliveryItem.deliveredQty?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
