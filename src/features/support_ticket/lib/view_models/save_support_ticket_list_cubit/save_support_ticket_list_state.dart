part of 'save_support_ticket_list_cubit.dart';

abstract class SaveSupportTicketListState extends Equatable {
  const SaveSupportTicketListState();
}

class SaveSupportTicketListInitial extends SaveSupportTicketListState {
  @override
  List<Object> get props => [];
}

class SupportTicketSaving extends SaveSupportTicketListState {
  @override
  List<Object?> get props => [];
}

class SupportTicketSaved extends SaveSupportTicketListState {
  final String? supportTicketId;

  const SupportTicketSaved({this.supportTicketId});
  @override
  List<Object?> get props => [supportTicketId];
}

class SupportTicketListSaving extends SaveSupportTicketListState {
  @override
  List<Object?> get props => [];
}

class SupportTicketListSaved extends SaveSupportTicketListState {
  @override
  List<Object?> get props => [];
}

class SupportTicketSavingFailed extends SaveSupportTicketListState {
  final String message;

  const SupportTicketSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class SupportTicketSubmissionFailed extends SaveSupportTicketListState {
  final String message;

  const SupportTicketSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
