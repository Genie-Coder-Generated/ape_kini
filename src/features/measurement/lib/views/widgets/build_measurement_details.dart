import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:measurement/view_models/measurement_selection_cubit/measurement_selection_cubit.dart';
import 'package:measurement/view_models/edit_measurement_cubit/edit_measurement_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:measurement/constants/measurement_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildMeasurementDetails extends StatelessWidget {
  const BuildMeasurementDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeasurementSelectionCubit, MeasurementSelectionState>(
      builder: (context, state) {
        if (state is MeasurementSelected) {
          final MeasurementEntity measurement = state.measurementEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Measurement BaseUnit Info -------
              Text(measurement.baseUnit ?? 'No baseUnit Available',
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No measurement selected.');
        }
      },
    );
  }
}
