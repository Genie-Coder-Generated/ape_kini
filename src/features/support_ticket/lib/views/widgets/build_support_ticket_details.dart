import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/view_models/support_ticket_selection_cubit/support_ticket_selection_cubit.dart';
import 'package:support_ticket/view_models/edit_support_ticket_cubit/edit_support_ticket_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:support_ticket/constants/support_ticket_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'support_ticket_image_picker.dart';

class BuildSupportTicketDetails extends StatelessWidget {
  const BuildSupportTicketDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SupportTicketSelectionCubit,
        SupportTicketSelectionState>(
      builder: (context, state) {
        if (state is SupportTicketSelected) {
          final SupportTicketEntity supportTicket = state.supportTicketEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (supportTicket.attachments != null)
                AppCircleAvatar(
                    imageSource: supportTicket.attachments?.first, radius: 100),

              // ----- SupportTicket TicketNumber Info -------
              Text(supportTicket.ticketNumber ?? 'No ticketNumber Available',
                  style: AppTextStyles.titleLarge),

              // ----- SupportTicket Subject Info -------
              Text(supportTicket.subject ?? 'No subject Available',
                  style: AppTextStyles.titleLarge),

              // ----- SupportTicket ResolvedAt Date Time Picker -------
              // ---- todo! make SupportTicketDatePicker widget
              AppDatePicker(
                cubit:
                    context.read<EditSupportTicketCubit>().resolvedAtFieldCubit,
                labelText: 'Select Resolved At',
                placeholderText: 'Tap to pick Resolved At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No supportTicket selected.');
        }
      },
    );
  }
}
