import 'package:support_ticket/data/enums/ticket_category.dart';

import 'package:support_ticket/data/enums/ticket_priority.dart';

import 'package:support_ticket/data/enums/ticket_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:support_ticket/applications/data/builders/i_builder/i_support_ticket_data_builder.dart';
import 'package:support_ticket/applications/data/models/support_ticket_form_data.dart';
import 'package:support_ticket/applications/managers/support_ticket_data_manager.dart';
import 'package:support_ticket/applications/managers/support_ticket_form_manager.dart';

import 'package:support_ticket/applications/managers/support_ticket_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:support_ticket/support_ticket.dart';

part 'edit_support_ticket_state.dart';

class EditSupportTicketCubit extends Cubit<EditSupportTicketState> {
  EditSupportTicketCubit({
    required this.supportTicketFormManager,
    required this.supportTicketDataManager,
    required this.supportTicketDataBuilder,
    required this.supportTicketImageStateManager,
  }) : super(const EditSupportTicketState());

  // ------- Field declarations -------
  final SupportTicketFormManager supportTicketFormManager;
  final SupportTicketDataManager supportTicketDataManager;
  final ISupportTicketDataBuilder supportTicketDataBuilder;

  final SupportTicketImageStateManager supportTicketImageStateManager;

  List<ImageFieldCubit> get attachmentsFieldCubit =>
      supportTicketFormManager.attachmentsCubit;

  TextFieldCubit get ticketNumberFieldCubit =>
      supportTicketFormManager.ticketNumberCubit;

  TextFieldCubit get subjectFieldCubit => supportTicketFormManager.subjectCubit;

  DateTimeCubit get resolvedAtFieldCubit =>
      supportTicketFormManager.resolvedAtCubit;

  TextFieldCubit get assignedToIdFieldCubit =>
      supportTicketFormManager.assignedToManager.idCubit;

  TextFieldCubit get assignedToNameFieldCubit =>
      supportTicketFormManager.assignedToManager.nameCubit;

  EnumOptionCubit<TicketCategory> get categoryNameFieldCubit =>
      supportTicketFormManager.categoryManager.nameCubit;

  EnumOptionCubit<TicketPriority> get priorityNameFieldCubit =>
      supportTicketFormManager.priorityManager.nameCubit;

  EnumOptionCubit<TicketStatus> get statusNameFieldCubit =>
      supportTicketFormManager.statusManager.nameCubit;

  TextFieldCubit get descriptionFieldCubit =>
      supportTicketFormManager.descriptionCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    supportTicketFormManager.clear();
    emit(const EditSupportTicketState());
  }

  void initialize(SupportTicketEntity? supportTicket) {
    final bool isUpdate = supportTicket?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        supportTicketId: supportTicket?.id,
      ),
    );

    if (!isUpdate || supportTicket == null) return;

    ticketNumberFieldCubit.onChanged(supportTicket.ticketNumber);

    subjectFieldCubit.onChanged(supportTicket.subject);

    assignedToIdFieldCubit.onChanged(supportTicket.assignedTo?.id);

    assignedToNameFieldCubit.onChanged(supportTicket.assignedTo?.name);

    descriptionFieldCubit.onChanged(supportTicket.description);
  }

  // -------- Submit SupportTicket Edit Form -------------
  void submitSupportTicketForm({String? supportTicketId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        supportTicketFormManager.validate(isCreating: supportTicketId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('SupportTicket Form validation failed')));
      return;
    }

    submit(supportTicketId: supportTicketId);
  }

  // ----- Save / Update the SupportTicket Entity -------
  Future<void> submit({String? supportTicketId}) async {
    final SupportTicketFormData? supportTicketFormData =
        _buildSupportTicketFormData(supportTicketId: supportTicketId);

    if (supportTicketFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid SupportTicket Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (supportTicketId == null) {
        supportTicketId = await supportTicketDataManager.saveSupportTicketInfo(
            supportTicketFormData: supportTicketFormData);
      } else {
        await supportTicketDataManager.updateSupportTicketInfo(
            supportTicketFormData: supportTicketFormData);
      }

      await supportTicketImageStateManager.uploadListImage(
        supportTicketId: supportTicketId,
        pickedFiles: supportTicketFormManager.attachmentsPickedFiles,
        cubits: attachmentsFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  SupportTicketFormData? _buildSupportTicketFormData(
      {String? supportTicketId}) {
    final SupportTicketEntity? supportTicketEntity =
        supportTicketFormManager.getSupportTicketEntity(
      supportTicketId: supportTicketId ?? state.supportTicketId,
    );

    return supportTicketDataBuilder.buildFormData(
      supportTicketEntity: supportTicketEntity,
    );
  }
}
