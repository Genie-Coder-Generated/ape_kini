import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:support_ticket/constants/support_ticket_txt_const.dart';

import 'support_ticket_app_bar_action_list.dart';

class SupportTicketAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const SupportTicketAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SupportTicketTxtConst.supportTickets,
      actions: supportTicketAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
