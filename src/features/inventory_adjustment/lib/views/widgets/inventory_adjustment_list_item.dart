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

class InventoryAdjustmentListItem extends StatelessWidget {
  const InventoryAdjustmentListItem(
      {super.key, required this.inventoryAdjustment});

  final InventoryAdjustmentEntity inventoryAdjustment;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          onTap: () => context
              .read<InventoryAdjustmentSelectionCubit>()
              .selectInventoryAdjustment(
                  inventoryAdjustmentEntity: inventoryAdjustment),
          title: Text(
            inventoryAdjustment.adjustmentType?.name ?? 'Adjustment Type',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            inventoryAdjustment.reason?.name ?? 'Reason',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            inventoryAdjustment.previousQuantity?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
