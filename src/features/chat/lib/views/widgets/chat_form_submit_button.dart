import 'package:chat/constants/chat_txt_const.dart';
import 'package:chat/view_models/edit_chat_cubit/edit_chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class ChatFormSubmitButton extends StatelessWidget {
  final String? chatId;

  const ChatFormSubmitButton({super.key, required this.chatId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditChatCubit, EditChatState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditChatCubit>();

        return AppButton(
          title: chatId == null ? ChatTxtConst.save : ChatTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitChatForm(chatId: chatId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditChatState state) {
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
