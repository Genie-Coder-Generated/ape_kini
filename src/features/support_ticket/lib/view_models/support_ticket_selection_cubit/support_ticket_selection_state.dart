part of 'support_ticket_selection_cubit.dart';

abstract class SupportTicketSelectionState extends Equatable {
  const SupportTicketSelectionState();
}

class SupportTicketSelectInitial extends SupportTicketSelectionState {
  @override
  List<Object> get props => [];
}

class SupportTicketSelected extends SupportTicketSelectionState {
  final SupportTicketEntity supportTicketEntity;

  const SupportTicketSelected(this.supportTicketEntity);

  @override
  List<Object> get props => [supportTicketEntity];
}

class SupportTicketUnSelect extends SupportTicketSelectionState {
  @override
  List<Object> get props => [];
}
