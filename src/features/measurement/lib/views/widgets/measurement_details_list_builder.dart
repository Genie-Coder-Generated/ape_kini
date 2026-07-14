import 'package:flutter/material.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:measurement/views/widgets/measurement_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class MeasurementDetailsListBuilder extends StatelessWidget {
  const MeasurementDetailsListBuilder({super.key, required this.measurements});

  final List<MeasurementEntity> measurements;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<MeasurementEntity>(
      child: Column(
        children: measurements
            .map((MeasurementEntity measurement) =>
                MeasurementDetailsListItem(measurement: measurement))
            .toList(),
      ),
    );
  }
}
