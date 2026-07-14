import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:unit/view_models/unit_selection_cubit/unit_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class UnitListItem extends StatelessWidget {
  const UnitListItem({
    super.key,
    required this.unit,
  });

  final UnitEntity unit;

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
          onTap: () =>
              context.read<UnitSelectionCubit>().selectUnit(unitEntity: unit),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            unit.unitName ?? 'Unit Name',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            unit.shortName ?? 'Short Name',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            unit.conversionFactor?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
