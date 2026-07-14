import 'package:flutter/material.dart';
import 'package:chat/views/screens/chat_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/view_models/edit_chat_cubit/edit_chat_cubit.dart';

class CreateChatFloatBtn extends StatelessWidget {
  const CreateChatFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createChatHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ChatEditScreen(),
        onWillPop: () => context.read<EditChatCubit>().clear(),
      ).show(),
    );
  }
}
