import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/view_models/delivery_history_selection_cubit/delivery_history_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class DeliveryHistoryListItem extends StatelessWidget {
  const DeliveryHistoryListItem({
    super.key,
    required this.deliveryHistory,
  });

  final DeliveryHistoryEntity deliveryHistory;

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
              .read<DeliveryHistorySelectionCubit>()
              .selectDeliveryHistory(deliveryHistoryEntity: deliveryHistory),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            deliveryHistory.orderId ?? 'Order ID',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            deliveryHistory.deliveryOutcome?.name ?? 'Delivery Outcome',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            deliveryHistory.deliveryFee?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
