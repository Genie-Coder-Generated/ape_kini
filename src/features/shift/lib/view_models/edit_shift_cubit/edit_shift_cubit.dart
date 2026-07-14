import 'package:shift/data/enums/shift_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:shift/applications/data/builders/i_builder/i_shift_data_builder.dart';
import 'package:shift/applications/data/models/shift_form_data.dart';
import 'package:shift/applications/managers/shift_data_manager.dart';
import 'package:shift/applications/managers/shift_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:shift/shift.dart';

part 'edit_shift_state.dart';

class EditShiftCubit extends Cubit<EditShiftState> {
  EditShiftCubit({
    required this.shiftFormManager,
    required this.shiftDataManager,
    required this.shiftDataBuilder,
    required this.riderSelectionCubit,
  }) : super(const EditShiftState());

  // ------- Field declarations -------
  final ShiftFormManager shiftFormManager;
  final ShiftDataManager shiftDataManager;
  final IShiftDataBuilder shiftDataBuilder;

  final RiderSelectionCubit riderSelectionCubit;

  TextFieldCubit get zoneFieldCubit => shiftFormManager.zoneCubit;

  TextFieldCubit get totalDeliveriesFieldCubit =>
      shiftFormManager.totalDeliveriesCubit;

  TextFieldCubit get totalEarningsFieldCubit =>
      shiftFormManager.totalEarningsCubit;

  TextFieldCubit get totalHoursFieldCubit => shiftFormManager.totalHoursCubit;

  DateTimeCubit get shiftDateFieldCubit => shiftFormManager.shiftDateCubit;

  DateTimeCubit get startTimeFieldCubit => shiftFormManager.startTimeCubit;

  DateTimeCubit get endTimeFieldCubit => shiftFormManager.endTimeCubit;

  EnumOptionCubit<ShiftStatus> get statusNameFieldCubit =>
      shiftFormManager.statusManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    shiftFormManager.clear();
    emit(const EditShiftState());
  }

  void initialize(ShiftEntity? shift) {
    final bool isUpdate = shift?.id != null;
    final String? riderId = riderSelectionCubit.selectedRider?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        shiftId: shift?.id,
        riderId: riderId,
      ),
    );

    if (!isUpdate || shift == null) return;

    zoneFieldCubit.onChanged(shift.zone);

    totalDeliveriesFieldCubit.onChanged(shift.totalDeliveries.toString());

    totalEarningsFieldCubit.onChanged(shift.totalEarnings?.toFormattedString());

    totalHoursFieldCubit.onChanged(shift.totalHours?.toFormattedString());
  }

  // -------- Submit Shift Edit Form -------------
  void submitShiftForm({String? shiftId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        shiftFormManager.validate(isCreating: shiftId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Shift Form validation failed')));
      return;
    }

    submit(shiftId: shiftId);
  }

  // ----- Save / Update the Shift Entity -------
  Future<void> submit({String? shiftId}) async {
    final ShiftFormData? shiftFormData = _buildShiftFormData(shiftId: shiftId);

    if (shiftFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Shift Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (shiftId == null) {
        shiftId =
            await shiftDataManager.saveShiftInfo(shiftFormData: shiftFormData);
      } else {
        await shiftDataManager.updateShiftInfo(shiftFormData: shiftFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ShiftFormData? _buildShiftFormData({String? shiftId}) {
    final ShiftEntity? shiftEntity = shiftFormManager.getShiftEntity(
      shiftId: shiftId ?? state.shiftId,
    );

    return shiftDataBuilder.buildFormData(
      shiftEntity: shiftEntity,
      riderId: state.riderId,
    );
  }
}
