import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:measurement/view_models/measurement_selection_cubit/measurement_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:date_time_converter/extensions/time_ago_extension.dart';

class MeasurementDetailsListItem extends StatelessWidget {
  const MeasurementDetailsListItem({
    super.key,
    required this.measurement,
  });

  final MeasurementEntity measurement;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<MeasurementSelectionCubit>()
          .selectMeasurement(measurementEntity: measurement),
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
                      measurement.description ?? 'Description',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
