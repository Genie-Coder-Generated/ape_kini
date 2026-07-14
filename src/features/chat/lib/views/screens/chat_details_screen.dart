import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:chat/views/widgets/create_chat_float_btn.dart';

import 'package:chat/views/widgets/chat_details_app_bar.dart';

import 'package:chat/views/widgets/build_chat_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/view_models/chat_selection_cubit/chat_selection_cubit.dart';

class ChatDetailsScreen extends StatelessWidget {
  const ChatDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<ChatSelectionCubit>().unSelectChat(),
      child: Scaffold(
        appBar: const ChatDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildChatDetails(),
        ),
        floatingActionButton: const CreateChatFloatBtn(),
      ),
    );
  }
}
