import 'package:support_ticket/constants/support_ticket_txt_const.dart';
import 'package:support_ticket/view_models/edit_support_ticket_cubit/edit_support_ticket_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class SupportTicketFormSubmitButton extends StatelessWidget {
  final String? supportTicketId;

  const SupportTicketFormSubmitButton(
      {super.key, required this.supportTicketId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditSupportTicketCubit, EditSupportTicketState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditSupportTicketCubit>();

        return AppButton(
          title: supportTicketId == null
              ? SupportTicketTxtConst.save
              : SupportTicketTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () =>
              cubit.submitSupportTicketForm(supportTicketId: supportTicketId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditSupportTicketState state) {
    if (state.formStatus is SubmissionSuccess) {
      Navigator.pop(context); // Close bottom sheet
    } else if (state.formStatus is SubmissionFailed) {
      final error = (state.formStatus as SubmissionFailed).message;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
    }
  }
}
