import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:support_ticket/view_models/edit_support_ticket_cubit/edit_support_ticket_cubit.dart';
import 'package:support_ticket/view_models/support_ticket_selection_cubit/support_ticket_selection_cubit.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/views/widgets/support_ticket_edit_form.dart';

class SupportTicketEditScreen extends StatelessWidget {
  const SupportTicketEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SupportTicketSelectionCubit,
        SupportTicketSelectionState>(
      builder: (context, state) {
        final SupportTicketEntity? supportTicket =
            _getSelectedSupportTicket(state);

        return WidgetInitializer<SupportTicketEntity?>(
          args: supportTicket,
          onInit: (entity) =>
              context.read<EditSupportTicketCubit>().initialize(entity),
          // SupportTicket Edit Form to Add or Update SupportTicket Info
          child: SupportTicketEditForm(supportTicket: supportTicket),
        );
      },
    );
  }

  SupportTicketEntity? _getSelectedSupportTicket(
      SupportTicketSelectionState state) {
    return state is SupportTicketSelected ? state.supportTicketEntity : null;
  }
}
