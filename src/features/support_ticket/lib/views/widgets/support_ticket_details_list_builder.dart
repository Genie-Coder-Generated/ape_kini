import 'package:flutter/material.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/views/widgets/support_ticket_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class SupportTicketDetailsListBuilder extends StatelessWidget {
  const SupportTicketDetailsListBuilder(
      {super.key, required this.supportTickets});

  final List<SupportTicketEntity> supportTickets;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<SupportTicketEntity>(
      child: Column(
        children: supportTickets
            .map((SupportTicketEntity supportTicket) =>
                SupportTicketDetailsListItem(supportTicket: supportTicket))
            .toList(),
      ),
    );
  }
}
