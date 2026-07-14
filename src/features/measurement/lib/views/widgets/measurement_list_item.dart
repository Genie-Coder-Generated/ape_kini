import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:measurement/view_models/measurement_selection_cubit/measurement_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:date_time_converter/extensions/time_ago_extension.dart';

class MeasurementListItem extends StatelessWidget {
  const MeasurementListItem({
    super.key,
    required this.measurement,
  });

  final MeasurementEntity measurement;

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
              .read<MeasurementSelectionCubit>()
              .selectMeasurement(measurementEntity: measurement),
          contentPadding: const EdgeInsets.all(16.0),
          subtitle: Text(
            measurement.description ?? 'Description',
            style: AppTextStyles.subtitle,
          ),
        ),
      ),
    );
  }
}
