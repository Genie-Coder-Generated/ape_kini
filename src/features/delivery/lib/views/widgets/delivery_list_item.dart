import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:delivery/view_models/delivery_selection_cubit/delivery_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class DeliveryListItem extends StatelessWidget {
  const DeliveryListItem({
    super.key,
    required this.delivery,
  });

  final DeliveryEntity delivery;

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
              .read<DeliverySelectionCubit>()
              .selectDelivery(deliveryEntity: delivery),
          contentPadding: const EdgeInsets.all(16.0),
          trailing: Text(
            delivery.totalPrice?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
