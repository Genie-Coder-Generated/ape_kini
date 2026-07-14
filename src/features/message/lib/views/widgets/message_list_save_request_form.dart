import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:message/assets/mock_data/fake_message_data.dart';
import 'package:message/view_models/save_message_list_cubit/save_message_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class MessageListSaveRequestForm extends StatelessWidget {
  const MessageListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveMessageListCubit>()
            .saveMessages(messages: fakeMessages),
      ),
    );
  }
}
