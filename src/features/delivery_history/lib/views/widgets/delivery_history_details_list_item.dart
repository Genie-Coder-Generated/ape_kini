import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/view_models/delivery_history_selection_cubit/delivery_history_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class DeliveryHistoryDetailsListItem extends StatelessWidget {
  const DeliveryHistoryDetailsListItem({
    super.key,
    required this.deliveryHistory,
  });

  final DeliveryHistoryEntity deliveryHistory;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<DeliveryHistorySelectionCubit>()
          .selectDeliveryHistory(deliveryHistoryEntity: deliveryHistory),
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
                      deliveryHistory.orderId ?? 'Order ID',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      deliveryHistory.deliveryOutcome?.name ??
                          'Delivery Outcome',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                deliveryHistory.deliveryFee?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
