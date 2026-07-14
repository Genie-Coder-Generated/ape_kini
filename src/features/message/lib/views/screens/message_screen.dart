import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:message/views/widgets/create_message_float_btn.dart';

import 'package:message/views/widgets/message_app_bar.dart';

import 'package:message/views/widgets/message_list_loader.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MessageAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const MessageListLoader(),
      ),
      floatingActionButton: const CreateMessageFloatBtn(),
    );
  }
}
