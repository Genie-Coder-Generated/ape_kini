import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/view_models/support_ticket_selection_cubit/support_ticket_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class SupportTicketDetailsListItem extends StatelessWidget {
  const SupportTicketDetailsListItem({
    super.key,
    required this.supportTicket,
  });

  final SupportTicketEntity supportTicket;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<SupportTicketSelectionCubit>()
          .selectSupportTicket(supportTicketEntity: supportTicket),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      supportTicket.ticketNumber ?? 'Ticket Number',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      supportTicket.category?.name ?? 'Category',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                supportTicket.createdAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
