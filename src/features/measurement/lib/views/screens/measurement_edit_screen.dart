import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:measurement/view_models/edit_measurement_cubit/edit_measurement_cubit.dart';
import 'package:measurement/view_models/measurement_selection_cubit/measurement_selection_cubit.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:measurement/views/widgets/measurement_edit_form.dart';

class MeasurementEditScreen extends StatelessWidget {
  const MeasurementEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeasurementSelectionCubit, MeasurementSelectionState>(
      builder: (context, state) {
        final MeasurementEntity? measurement = _getSelectedMeasurement(state);

        return WidgetInitializer<MeasurementEntity?>(
          args: measurement,
          onInit: (entity) =>
              context.read<EditMeasurementCubit>().initialize(entity),
          // Measurement Edit Form to Add or Update Measurement Info
          child: MeasurementEditForm(measurement: measurement),
        );
      },
    );
  }

  MeasurementEntity? _getSelectedMeasurement(MeasurementSelectionState state) {
    return state is MeasurementSelected ? state.measurementEntity : null;
  }
}
