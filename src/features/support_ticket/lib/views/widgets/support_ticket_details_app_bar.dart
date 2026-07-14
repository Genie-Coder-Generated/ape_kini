import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:support_ticket/constants/support_ticket_txt_const.dart';

import 'support_ticket_details_app_bar_action_list.dart';

class SupportTicketDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const SupportTicketDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SupportTicketTxtConst.supportTicketDetails,
      actions: supportTicketDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
