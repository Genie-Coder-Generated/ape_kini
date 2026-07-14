import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/view_models/support_ticket_selection_cubit/support_ticket_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class SupportTicketListItem extends StatelessWidget {
  const SupportTicketListItem({
    super.key,
    required this.supportTicket,
  });

  final SupportTicketEntity supportTicket;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<SupportTicketSelectionCubit>()
              .selectSupportTicket(supportTicketEntity: supportTicket),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            supportTicket.ticketNumber ?? 'Ticket Number',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            supportTicket.category?.name ?? 'Category',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            supportTicket.createdAt?.toTimeAgo ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
