import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:message/views/widgets/create_message_float_btn.dart';

import 'package:message/views/widgets/message_details_app_bar.dart';

import 'package:message/views/widgets/build_message_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:message/view_models/message_selection_cubit/message_selection_cubit.dart';

class MessageDetailsScreen extends StatelessWidget {
  const MessageDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<MessageSelectionCubit>().unSelectMessage(),
      child: Scaffold(
        appBar: const MessageDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildMessageDetails(),
        ),
        floatingActionButton: const CreateMessageFloatBtn(),
      ),
    );
  }
}
