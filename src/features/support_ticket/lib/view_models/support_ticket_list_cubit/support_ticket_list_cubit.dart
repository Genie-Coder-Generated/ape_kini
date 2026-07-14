import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/applications/data/models/support_ticket_list_query.dart';
import 'package:support_ticket/support_ticket.dart';

// ----- SupportTicket List Cubit state ------
part 'support_ticket_list_state.dart';

// SupportTicket List Cubit
class SupportTicketListCubit extends Cubit<SupportTicketListState> {
  SupportTicketListCubit({required this.getStreamAllSupportTickets})
      : super(SupportTicketListInitial());

  final GetStreamAllSupportTickets getStreamAllSupportTickets;

  // -------- Load Stream SupportTicket List --------
  void loadAllSupportTickets() {
    debugPrint('SupportTicketCubit | loadAllSupportTickets | ');
    getStreamAllSupportTickets.loadStreamData(
      params: SupportTicketListQuery(),
      onLoading: () => emit(SupportTicketListLoading()),
      onEmpty: () => emit(SupportTicketListEmpty()),
      onSuccess: (supportTicketList) =>
          emit(SupportTicketListLoaded(supportTicketList: supportTicketList)),
      onFailed: (message) =>
          emit(SupportTicketListLoadingFailed(message: message)),
    );
  }
}
