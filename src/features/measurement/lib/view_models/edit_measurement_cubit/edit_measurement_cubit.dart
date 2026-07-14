import 'package:measurement/data/enums/measurement_type.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:measurement/applications/data/builders/i_builder/i_measurement_data_builder.dart';
import 'package:measurement/applications/data/models/measurement_form_data.dart';
import 'package:measurement/applications/managers/measurement_data_manager.dart';
import 'package:measurement/applications/managers/measurement_form_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:measurement/measurement.dart';

part 'edit_measurement_state.dart';

class EditMeasurementCubit extends Cubit<EditMeasurementState> {
  EditMeasurementCubit({
    required this.measurementFormManager,
    required this.measurementDataManager,
    required this.measurementDataBuilder,
  }) : super(const EditMeasurementState());

  // ------- Field declarations -------
  final MeasurementFormManager measurementFormManager;
  final MeasurementDataManager measurementDataManager;
  final IMeasurementDataBuilder measurementDataBuilder;

  TextFieldCubit get baseUnitFieldCubit => measurementFormManager.baseUnitCubit;

  EnumOptionCubit<MeasurementType> get nameNameFieldCubit =>
      measurementFormManager.nameManager.nameCubit;

  TextFieldCubit get descriptionFieldCubit =>
      measurementFormManager.descriptionCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    measurementFormManager.clear();
    emit(const EditMeasurementState());
  }

  void initialize(MeasurementEntity? measurement) {
    final bool isUpdate = measurement?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        measurementId: measurement?.id,
      ),
    );

    if (!isUpdate || measurement == null) return;

    baseUnitFieldCubit.onChanged(measurement.baseUnit);

    descriptionFieldCubit.onChanged(measurement.description);
  }

  // -------- Submit Measurement Edit Form -------------
  void submitMeasurementForm({String? measurementId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        measurementFormManager.validate(isCreating: measurementId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Measurement Form validation failed')));
      return;
    }

    submit(measurementId: measurementId);
  }

  // ----- Save / Update the Measurement Entity -------
  Future<void> submit({String? measurementId}) async {
    final MeasurementFormData? measurementFormData =
        _buildMeasurementFormData(measurementId: measurementId);

    if (measurementFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Measurement Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (measurementId == null) {
        measurementId = await measurementDataManager.saveMeasurementInfo(
            measurementFormData: measurementFormData);
      } else {
        await measurementDataManager.updateMeasurementInfo(
            measurementFormData: measurementFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  MeasurementFormData? _buildMeasurementFormData({String? measurementId}) {
    final MeasurementEntity? measurementEntity =
        measurementFormManager.getMeasurementEntity(
      measurementId: measurementId ?? state.measurementId,
    );

    return measurementDataBuilder.buildFormData(
      measurementEntity: measurementEntity,
    );
  }
}
