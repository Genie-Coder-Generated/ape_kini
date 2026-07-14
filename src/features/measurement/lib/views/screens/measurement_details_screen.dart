import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:measurement/views/widgets/create_measurement_float_btn.dart';

import 'package:measurement/views/widgets/measurement_details_app_bar.dart';

import 'package:measurement/views/widgets/build_measurement_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:measurement/view_models/measurement_selection_cubit/measurement_selection_cubit.dart';

class MeasurementDetailsScreen extends StatelessWidget {
  const MeasurementDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<MeasurementSelectionCubit>().unSelectMeasurement(),
      child: Scaffold(
        appBar: const MeasurementDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildMeasurementDetails(),
        ),
        floatingActionButton: const CreateMeasurementFloatBtn(),
      ),
    );
  }
}
