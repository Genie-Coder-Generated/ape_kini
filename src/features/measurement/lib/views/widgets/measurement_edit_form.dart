import 'package:flutter/material.dart';
import 'package:measurement/constants/measurement_txt_const.dart';
import 'measurement_text_field.dart';
import 'measurement_form_submit_button.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:measurement/view_models/edit_measurement_cubit/edit_measurement_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class MeasurementEditForm extends StatelessWidget {
  const MeasurementEditForm({super.key, this.measurement});

  final MeasurementEntity? measurement;

  @override
  Widget build(BuildContext context) {
    final editMeasurementCubit = context.read<EditMeasurementCubit>();
    final formKey = editMeasurementCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditMeasurementCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editMeasurementCubit.state.isUpdate || measurement?.id != null
                  ? MeasurementTxtConst.updateMeasurement
                  : MeasurementTxtConst.newMeasurement,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Measurement Base Unit input Field -------
            MeasurementTextField(
              labelText: MeasurementTxtConst.measurementBaseUnit,
              hintText: MeasurementTxtConst.enterMeasurementBaseUnit,
              fieldCubit: editMeasurementCubit.baseUnitFieldCubit,
            ),

            // ----- Measurement Description input Field -------
            MeasurementTextField(
              labelText: MeasurementTxtConst.measurementDescription,
              hintText: MeasurementTxtConst.enterMeasurementDescription,
              fieldCubit: editMeasurementCubit.descriptionFieldCubit,
            ),

            const SizedBox(height: 8),

            MeasurementFormSubmitButton(measurementId: measurement?.id),
          ],
        ),
      ),
    );
  }
}
