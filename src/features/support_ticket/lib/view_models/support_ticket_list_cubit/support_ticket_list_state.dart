part of 'support_ticket_list_cubit.dart';

abstract class SupportTicketListState extends Equatable {
  const SupportTicketListState();
}

class SupportTicketListInitial extends SupportTicketListState {
  @override
  List<Object> get props => [];
}

class SupportTicketListLoading extends SupportTicketListState {
  @override
  List<Object?> get props => [];
}

class SupportTicketListEmpty extends SupportTicketListState {
  @override
  List<Object> get props => [];
}

class SupportTicketListLoaded extends SupportTicketListState {
  final List<SupportTicketEntity> supportTicketList;

  const SupportTicketListLoaded({required this.supportTicketList});

  @override
  List<Object> get props => [supportTicketList];
}

class SupportTicketListLoadingFailed extends SupportTicketListState {
  final String message;

  const SupportTicketListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
