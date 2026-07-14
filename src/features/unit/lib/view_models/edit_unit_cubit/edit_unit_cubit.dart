import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:unit/applications/data/builders/i_builder/i_unit_data_builder.dart';
import 'package:unit/applications/data/models/unit_form_data.dart';
import 'package:unit/applications/managers/unit_data_manager.dart';
import 'package:unit/applications/managers/unit_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:unit/unit.dart';

part 'edit_unit_state.dart';

class EditUnitCubit extends Cubit<EditUnitState> {
  EditUnitCubit({
    required this.unitFormManager,
    required this.unitDataManager,
    required this.unitDataBuilder,
    required this.measurementSelectionCubit,
  }) : super(const EditUnitState());

  // ------- Field declarations -------
  final UnitFormManager unitFormManager;
  final UnitDataManager unitDataManager;
  final IUnitDataBuilder unitDataBuilder;

  final MeasurementSelectionCubit measurementSelectionCubit;

  TextFieldCubit get unitNameFieldCubit => unitFormManager.unitNameCubit;

  TextFieldCubit get shortNameFieldCubit => unitFormManager.shortNameCubit;

  TextFieldCubit get conversionFactorFieldCubit =>
      unitFormManager.conversionFactorCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    unitFormManager.clear();
    emit(const EditUnitState());
  }

  void initialize(UnitEntity? unit) {
    final bool isUpdate = unit?.unitId != null;
    final String? measurementId =
        measurementSelectionCubit.selectedMeasurement?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        unitId: unit?.unitId,
        measurementId: measurementId,
      ),
    );

    if (!isUpdate || unit == null) return;

    unitNameFieldCubit.onChanged(unit.unitName);

    shortNameFieldCubit.onChanged(unit.shortName);

    conversionFactorFieldCubit
        .onChanged(unit.conversionFactor?.toFormattedString());
  }

  // -------- Submit Unit Edit Form -------------
  void submitUnitForm({String? unitId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        unitFormManager.validate(isCreating: unitId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Unit Form validation failed')));
      return;
    }

    submit(unitId: unitId);
  }

  // ----- Save / Update the Unit Entity -------
  Future<void> submit({String? unitId}) async {
    final UnitFormData? unitFormData = _buildUnitFormData(unitId: unitId);

    if (unitFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Unit Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (unitId == null) {
        unitId = await unitDataManager.saveUnitInfo(unitFormData: unitFormData);
      } else {
        await unitDataManager.updateUnitInfo(unitFormData: unitFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  UnitFormData? _buildUnitFormData({String? unitId}) {
    final UnitEntity? unitEntity = unitFormManager.getUnitEntity(
      unitId: unitId ?? state.unitId,
    );

    return unitDataBuilder.buildFormData(
      unitEntity: unitEntity,
      measurementId: state.measurementId,
    );
  }
}
