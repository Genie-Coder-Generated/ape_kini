import 'package:flutter/material.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:support_ticket/views/widgets/support_ticket_list_item.dart';

class SupportTicketListBuilder extends StatelessWidget {
  const SupportTicketListBuilder({super.key, required this.supportTickets});

  final List<SupportTicketEntity> supportTickets;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<SupportTicketEntity>(
      listData: supportTickets,
      child: (SupportTicketEntity supportTicket) =>
          SupportTicketListItem(supportTicket: supportTicket),
    );
  }
}
