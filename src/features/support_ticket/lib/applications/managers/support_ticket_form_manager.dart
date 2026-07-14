import 'package:support_ticket/data/enums/ticket_category.dart';

import 'package:support_ticket/data/enums/ticket_priority.dart';

import 'package:support_ticket/data/enums/ticket_status.dart';

import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:cross_file/cross_file.dart';

class SupportTicketFormManager {
  SupportTicketFormManager({
    required this.attachmentsFieldCubit,
    required this.ticketNumberFieldCubit,
    required this.subjectFieldCubit,
    required this.resolvedAtFieldCubit,
    required this.categoryFieldCubit,
    required this.priorityFieldCubit,
    required this.statusFieldCubit,
    required this.descriptionFieldCubit,
  });

  // ------- Declare Fields -------

  final List<ImageFieldCubit> attachmentsFieldCubit;

  final TextFieldCubit ticketNumberFieldCubit;

  final TextFieldCubit subjectFieldCubit;

  final DateTimeCubit resolvedAtFieldCubit;

  final EnumOptionCubit<TicketCategory> categoryFieldCubit;

  final EnumOptionCubit<TicketPriority> priorityFieldCubit;

  final EnumOptionCubit<TicketStatus> statusFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  // ------- Getters -------

  List<ImageFieldCubit> get attachmentsCubit => attachmentsFieldCubit;

  TextFieldCubit get ticketNumberCubit => ticketNumberFieldCubit;

  TextFieldCubit get subjectCubit => subjectFieldCubit;

  DateTimeCubit get resolvedAtCubit => resolvedAtFieldCubit;

  EnumOptionCubit<TicketCategory> get categoryCubit => categoryFieldCubit;

  EnumOptionCubit<TicketPriority> get priorityCubit => priorityFieldCubit;

  EnumOptionCubit<TicketStatus> get statusCubit => statusFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  // ------- Value getters -------

  List<String>? get attachments => attachmentsFieldCubit
      .map((cubit) => cubit.state.imageUrl)
      .whereType<String>()
      .toList();
  List<XFile>? get attachmentsPickedFiles => attachmentsFieldCubit
      .map((cubit) => cubit.state.pickedFile)
      .whereType<XFile>()
      .toList();

  String? get ticketNumber => ticketNumberFieldCubit.state.value;

  String? get subject => subjectFieldCubit.state.value;

  DateTime? get resolvedAt => resolvedAtFieldCubit.state.value;

  TicketCategory? get category => categoryFieldCubit.state.selectedOption?.type;

  TicketPriority? get priority => priorityFieldCubit.state.selectedOption?.type;

  TicketStatus? get status => statusFieldCubit.state.selectedOption?.type;

  String? get description => descriptionFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    for (final cubit in attachmentsFieldCubit) {
      cubit.clear();
    }

    ticketNumberFieldCubit.clear();

    subjectFieldCubit.clear();

    resolvedAtFieldCubit.clear();

    categoryFieldCubit.unSelectOption();

    priorityFieldCubit.unSelectOption();

    statusFieldCubit.unSelectOption();

    descriptionFieldCubit.clear();

    debugPrint('SupportTicketFormManager | clear |'
        '\n attachmentsPickedFiles count: ${attachmentsPickedFiles?.length ?? 0}'
        '\n ticketNumber: ${ticketNumberFieldCubit.state.value}'
        '\n subject: ${subjectFieldCubit.state.value}'
        '\n resolvedAt: ${resolvedAtFieldCubit.state.value}'
        '\n category: ${categoryFieldCubit.state.selectedOption?.type?.name}'
        '\n priority: ${priorityFieldCubit.state.selectedOption?.type?.name}'
        '\n status: ${statusFieldCubit.state.selectedOption?.type?.name}'
        '\n description: ${descriptionFieldCubit.state.value}');
  }

  /// ------- Get SupportTicketEntity from form -------
  SupportTicketEntity? getSupportTicketEntity({
    String? supportTicketId,
  }) {
    // Validation is only required if creating a new supportTicket
    final bool isCreating = supportTicketId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SupportTicketEntity(
      attachments: attachments,
      id: supportTicketId,
      ticketNumber: ticketNumber,
      subject: subject,
      resolvedAt: resolvedAt,
      createdAt: isCreating ? DateTime.now() : null,
      category: category,
      priority: priority,
      status: status,
      description: description,
    );
  }
}
