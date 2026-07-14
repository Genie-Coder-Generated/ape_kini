import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:measurement/views/widgets/create_measurement_float_btn.dart';

import 'package:measurement/views/widgets/measurement_app_bar.dart';

import 'package:measurement/views/widgets/measurement_list_loader.dart';

class MeasurementScreen extends StatelessWidget {
  const MeasurementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MeasurementAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const MeasurementListLoader(),
      ),
      floatingActionButton: const CreateMeasurementFloatBtn(),
    );
  }
}
