import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:support_ticket/views/widgets/create_support_ticket_float_btn.dart';

import 'package:support_ticket/views/widgets/support_ticket_app_bar.dart';

import 'package:support_ticket/views/widgets/support_ticket_list_loader.dart';

class SupportTicketScreen extends StatelessWidget {
  const SupportTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SupportTicketAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const SupportTicketListLoader(),
      ),
      floatingActionButton: const CreateSupportTicketFloatBtn(),
    );
  }
}
