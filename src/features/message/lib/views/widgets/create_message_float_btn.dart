import 'package:flutter/material.dart';
import 'package:message/views/screens/message_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:message/view_models/edit_message_cubit/edit_message_cubit.dart';

class CreateMessageFloatBtn extends StatelessWidget {
  const CreateMessageFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createMessageHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const MessageEditScreen(),
        onWillPop: () => context.read<EditMessageCubit>().clear(),
      ).show(),
    );
  }
}
