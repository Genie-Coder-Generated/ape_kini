import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:support_ticket/support_ticket.dart';
import 'package:support_ticket/applications/managers/support_ticket_data_manager.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/applications/data/models/support_ticket_form_data.dart';

// SupportTicket save list item state
part 'save_support_ticket_list_state.dart';

// Start SupportTicket Save List Item Cubit from here
class SaveSupportTicketListCubit extends Cubit<SaveSupportTicketListState> {
  SaveSupportTicketListCubit({
    required this.supportTicketDataManager,
  }) : super(SaveSupportTicketListInitial());

  final SupportTicketDataManager supportTicketDataManager;

  Future<void> saveSupportTickets(
      {required List<SupportTicketEntity> supportTickets}) async {
    emit(SupportTicketListSaving());

    for (var supportTicketEntity in supportTickets) {
      emit(SupportTicketSaving());

      final SupportTicketFormData supportTicketFormData = SupportTicketFormData(
        supportTicketEntity: supportTicketEntity,
      );

      supportTicketDataManager.saveSupportTicketInfo(
          supportTicketFormData: supportTicketFormData);
    }

    emit(SupportTicketListSaved());
  }
}
