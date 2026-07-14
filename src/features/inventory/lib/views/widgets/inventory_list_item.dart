import 'package:data_parser/data_parser.dart';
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

class InventoryListItem extends StatelessWidget {
  const InventoryListItem({
    super.key,
    required this.inventory,
  });

  final InventoryEntity inventory;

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
              .read<InventorySelectionCubit>()
              .selectInventory(inventoryEntity: inventory),
          contentPadding: const EdgeInsets.all(16.0),
          subtitle: Text(
            inventory.binLocation ?? 'Bin Location',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            inventory.currentStock?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
