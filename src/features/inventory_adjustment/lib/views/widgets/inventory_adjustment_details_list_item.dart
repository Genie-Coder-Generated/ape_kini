import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:inventory_adjustment/view_models/inventory_adjustment_selection_cubit/inventory_adjustment_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class InventoryAdjustmentDetailsListItem extends StatelessWidget {
  const InventoryAdjustmentDetailsListItem({
    super.key,
    required this.inventoryAdjustment,
  });

  final InventoryAdjustmentEntity inventoryAdjustment;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<InventoryAdjustmentSelectionCubit>()
          .selectInventoryAdjustment(
              inventoryAdjustmentEntity: inventoryAdjustment),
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
                      inventoryAdjustment.adjustmentType?.name ??
                          'Adjustment Type',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      inventoryAdjustment.reason?.name ?? 'Reason',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                inventoryAdjustment.previousQuantity?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
