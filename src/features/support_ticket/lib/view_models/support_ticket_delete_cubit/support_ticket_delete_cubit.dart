import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:support_ticket/support_ticket.dart';
import 'package:support_ticket/applications/data/models/support_ticket_delete_data.dart';
import 'package:support_ticket/applications/managers/support_ticket_data_manager.dart';
import 'package:support_ticket/applications/data/builders/i_builder/i_support_ticket_data_builder.dart';
import 'package:support_ticket/applications/managers/support_ticket_form_manager.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:support_ticket/applications/managers/support_ticket_image_state_manager.dart';

part 'support_ticket_delete_state.dart';

class SupportTicketDeleteCubit extends Cubit<SupportTicketDeleteState> {
  SupportTicketDeleteCubit({
    required this.supportTicketFormManager,
    required this.supportTicketDataBuilder,
    required this.supportTicketDataManager,
    required this.supportTicketImageStateManager,
  }) : super(const SupportTicketDeleteState());

  final SupportTicketFormManager supportTicketFormManager;
  final SupportTicketDataManager supportTicketDataManager;
  final ISupportTicketDataBuilder supportTicketDataBuilder;

  final SupportTicketImageStateManager supportTicketImageStateManager;

  List<ImageFieldCubit> get attachmentsFieldCubit =>
      supportTicketFormManager.attachmentsCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteSupportTicketFromForm({
    required String supportTicketId,
  }) async {
    await deleteSupportTicket(
      supportTicketId: supportTicketId,
      attachments: attachmentsFieldCubit
          .map((cubit) => cubit.state.imageUrl)
          .whereType<String>()
          .toList(),
      attachmentsCubit: attachmentsFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteSupportTicketByEntity({
    required SupportTicketEntity supportTicketEntity,
  }) async {
    await deleteSupportTicket(
      supportTicketId: supportTicketEntity.id,
      attachments: supportTicketEntity.attachments,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteSupportTicket({
    required String? supportTicketId,
    List<String>? attachments,
    List<ImageFieldCubit>? attachmentsCubit,
  }) async {
    final SupportTicketDeleteData? deleteData = _buildSupportTicketDeleteData(
      supportTicketId: supportTicketId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase SupportTicket document data
        supportTicketDataManager.deleteSupportTicketInfo(
          supportTicketDeleteData: deleteData,
        ),

        // 2. Clean up SupportTicket Images

        supportTicketImageStateManager.deleteListImage(
          imgUrls: attachments,
          cubits: attachmentsCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('SupportTicketDeleteCubit | deleteSupportTicket | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  SupportTicketDeleteData? _buildSupportTicketDeleteData({
    required String? supportTicketId,
  }) {
    return supportTicketDataBuilder.buildDeleteData(
      supportTicketId: supportTicketId,
    );
  }
}
