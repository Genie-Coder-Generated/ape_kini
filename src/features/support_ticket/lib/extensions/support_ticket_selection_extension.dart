import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/view_models/support_ticket_selection_cubit/support_ticket_selection_cubit.dart';

extension SupportTicketSelectionExtension on SupportTicketSelectionCubit {
  SupportTicketEntity? get selectedSupportTicket {
    final state = this.state;
    return state is SupportTicketSelected ? state.supportTicketEntity : null;
  }
}
