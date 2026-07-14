import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:measurement/assets/mock_data/fake_measurement_data.dart';
import 'package:measurement/view_models/save_measurement_list_cubit/save_measurement_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class MeasurementListSaveRequestForm extends StatelessWidget {
  const MeasurementListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveMeasurementListCubit>()
            .saveMeasurements(measurements: fakeMeasurements),
      ),
    );
  }
}
