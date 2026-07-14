import 'package:earning/data/enums/earning_type.dart';

import 'package:earning/data/enums/earning_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:earning/applications/data/builders/i_builder/i_earning_data_builder.dart';
import 'package:earning/applications/data/models/earning_form_data.dart';
import 'package:earning/applications/managers/earning_data_manager.dart';
import 'package:earning/applications/managers/earning_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:earning/earning.dart';

part 'edit_earning_state.dart';

class EditEarningCubit extends Cubit<EditEarningState> {
  EditEarningCubit({
    required this.earningFormManager,
    required this.earningDataManager,
    required this.earningDataBuilder,
    required this.riderSelectionCubit,
  }) : super(const EditEarningState());

  // ------- Field declarations -------
  final EarningFormManager earningFormManager;
  final EarningDataManager earningDataManager;
  final IEarningDataBuilder earningDataBuilder;

  final RiderSelectionCubit riderSelectionCubit;

  TextFieldCubit get amountFieldCubit => earningFormManager.amountCubit;

  DateTimeCubit get processedAtFieldCubit =>
      earningFormManager.processedAtCubit;

  EnumOptionCubit<EarningType> get earningTypeNameFieldCubit =>
      earningFormManager.earningTypeManager.nameCubit;

  EnumOptionCubit<EarningStatus> get statusNameFieldCubit =>
      earningFormManager.statusManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    earningFormManager.clear();
    emit(const EditEarningState());
  }

  void initialize(EarningEntity? earning) {
    final bool isUpdate = earning?.id != null;
    final String? riderId = riderSelectionCubit.selectedRider?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        earningId: earning?.id,
        riderId: riderId,
      ),
    );

    if (!isUpdate || earning == null) return;

    amountFieldCubit.onChanged(earning.amount?.toFormattedString());
  }

  // -------- Submit Earning Edit Form -------------
  void submitEarningForm({String? earningId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        earningFormManager.validate(isCreating: earningId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Earning Form validation failed')));
      return;
    }

    submit(earningId: earningId);
  }

  // ----- Save / Update the Earning Entity -------
  Future<void> submit({String? earningId}) async {
    final EarningFormData? earningFormData =
        _buildEarningFormData(earningId: earningId);

    if (earningFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Earning Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (earningId == null) {
        earningId = await earningDataManager.saveEarningInfo(
            earningFormData: earningFormData);
      } else {
        await earningDataManager.updateEarningInfo(
            earningFormData: earningFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  EarningFormData? _buildEarningFormData({String? earningId}) {
    final EarningEntity? earningEntity = earningFormManager.getEarningEntity(
      earningId: earningId ?? state.earningId,
    );

    return earningDataBuilder.buildFormData(
      earningEntity: earningEntity,
      riderId: state.riderId,
    );
  }
}
