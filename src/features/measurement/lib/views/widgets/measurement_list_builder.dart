import 'package:flutter/material.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:measurement/views/widgets/measurement_list_item.dart';

class MeasurementListBuilder extends StatelessWidget {
  const MeasurementListBuilder({super.key, required this.measurements});

  final List<MeasurementEntity> measurements;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<MeasurementEntity>(
      listData: measurements,
      child: (MeasurementEntity measurement) =>
          MeasurementListItem(measurement: measurement),
    );
  }
}
