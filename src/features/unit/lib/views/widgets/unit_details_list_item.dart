import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:unit/view_models/unit_selection_cubit/unit_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class UnitDetailsListItem extends StatelessWidget {
  const UnitDetailsListItem({
    super.key,
    required this.unit,
  });

  final UnitEntity unit;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          context.read<UnitSelectionCubit>().selectUnit(unitEntity: unit),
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
                      unit.unitName ?? 'Unit Name',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      unit.shortName ?? 'Short Name',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                unit.conversionFactor?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
