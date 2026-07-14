import 'package:message/constants/message_txt_const.dart';
import 'package:message/view_models/edit_message_cubit/edit_message_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class MessageFormSubmitButton extends StatelessWidget {
  final String? messageId;

  const MessageFormSubmitButton({super.key, required this.messageId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditMessageCubit, EditMessageState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditMessageCubit>();

        return AppButton(
          title:
              messageId == null ? MessageTxtConst.save : MessageTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitMessageForm(messageId: messageId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditMessageState state) {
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
