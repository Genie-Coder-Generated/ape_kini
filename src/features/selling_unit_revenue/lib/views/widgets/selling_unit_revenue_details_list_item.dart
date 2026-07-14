import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:selling_unit_revenue/view_models/selling_unit_revenue_selection_cubit/selling_unit_revenue_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class SellingUnitRevenueDetailsListItem extends StatelessWidget {
  const SellingUnitRevenueDetailsListItem({
    super.key,
    required this.sellingUnitRevenue,
  });

  final SellingUnitRevenueEntity sellingUnitRevenue;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<SellingUnitRevenueSelectionCubit>()
          .selectSellingUnitRevenue(
              sellingUnitRevenueEntity: sellingUnitRevenue),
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
                      sellingUnitRevenue.quantitySold?.toFormattedString() ??
                          '',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                sellingUnitRevenue.revenue?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
