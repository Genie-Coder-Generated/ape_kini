import 'package:flutter/material.dart';
import 'package:chat/views/widgets/chat_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class ChatCreateActionBtn extends StatelessWidget {
  const ChatCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake Chat List',
          child: const ChatListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
