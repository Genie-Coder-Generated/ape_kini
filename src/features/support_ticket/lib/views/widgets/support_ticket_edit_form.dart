import 'package:flutter/material.dart';
import 'package:support_ticket/constants/support_ticket_txt_const.dart';
import 'support_ticket_text_field.dart';
import 'support_ticket_form_submit_button.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/view_models/edit_support_ticket_cubit/edit_support_ticket_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'package:support_ticket/views/widgets/support_ticket_multi_image_picker.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class SupportTicketEditForm extends StatelessWidget {
  const SupportTicketEditForm({super.key, this.supportTicket});

  final SupportTicketEntity? supportTicket;

  @override
  Widget build(BuildContext context) {
    final editSupportTicketCubit = context.read<EditSupportTicketCubit>();
    final formKey = editSupportTicketCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditSupportTicketCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editSupportTicketCubit.state.isUpdate || supportTicket?.id != null
                  ? SupportTicketTxtConst.updateSupportTicket
                  : SupportTicketTxtConst.newSupportTicket,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- SupportTicket Attachments List Picker -------
            SupportTicketMultiImagePicker(
              imgUrls: supportTicket?.attachments,
              cubits:
                  context.read<EditSupportTicketCubit>().attachmentsFieldCubit,
            ),

            // ----- SupportTicket Ticket Number input Field -------
            SupportTicketTextField(
              labelText: SupportTicketTxtConst.supportTicketTicketNumber,
              hintText: SupportTicketTxtConst.enterSupportTicketTicketNumber,
              fieldCubit: editSupportTicketCubit.ticketNumberFieldCubit,
            ),

            // ----- SupportTicket Subject input Field -------
            SupportTicketTextField(
              labelText: SupportTicketTxtConst.supportTicketSubject,
              hintText: SupportTicketTxtConst.enterSupportTicketSubject,
              fieldCubit: editSupportTicketCubit.subjectFieldCubit,
            ),

            // ----- SupportTicket Resolved At Date Time Picker -------
            AppDatePicker(
              cubit:
                  context.read<EditSupportTicketCubit>().resolvedAtFieldCubit,
              labelText: 'Select Resolved At',
              placeholderText: 'Tap to pick Resolved At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- SupportTicket Assigned To ID input Field -------
            SupportTicketTextField(
              labelText: SupportTicketTxtConst.supportTicketAssignedToId,
              hintText: SupportTicketTxtConst.enterSupportTicketAssignedToId,
              fieldCubit: editSupportTicketCubit.assignedToIdFieldCubit,
            ),

            // ----- SupportTicket Assigned To Name input Field -------
            SupportTicketTextField(
              labelText: SupportTicketTxtConst.supportTicketAssignedToName,
              hintText: SupportTicketTxtConst.enterSupportTicketAssignedToName,
              fieldCubit: editSupportTicketCubit.assignedToNameFieldCubit,
            ),

            // ----- SupportTicket Description input Field -------
            SupportTicketTextField(
              labelText: SupportTicketTxtConst.supportTicketDescription,
              hintText: SupportTicketTxtConst.enterSupportTicketDescription,
              fieldCubit: editSupportTicketCubit.descriptionFieldCubit,
            ),

            const SizedBox(height: 8),

            SupportTicketFormSubmitButton(supportTicketId: supportTicket?.id),
          ],
        ),
      ),
    );
  }
}
