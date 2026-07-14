import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:inventory/view_models/inventory_selection_cubit/inventory_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class InventoryDetailsListItem extends StatelessWidget {
  const InventoryDetailsListItem({
    super.key,
    required this.inventory,
  });

  final InventoryEntity inventory;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<InventorySelectionCubit>()
          .selectInventory(inventoryEntity: inventory),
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
                      inventory.binLocation ?? 'Bin Location',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                inventory.currentStock?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
