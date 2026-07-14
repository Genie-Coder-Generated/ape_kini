import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:support_ticket/constants/support_ticket_router_path_const.dart';

// SupportTicket selection state class
part 'support_ticket_selection_state.dart';

// Start SupportTicket Selection Cubit from here
class SupportTicketSelectionCubit extends Cubit<SupportTicketSelectionState>
    implements Disposable {
  SupportTicketSelectionCubit() : super(SupportTicketSelectInitial());

  void selectSupportTicket({required SupportTicketEntity supportTicketEntity}) {
    debugPrint(
        'SelectSupportTicketCubit | selectSupportTicket | ${supportTicketEntity.toString()}');
    emit(SupportTicketSelected(supportTicketEntity));
  }

  void unSelectSupportTicket() => emit(SupportTicketUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
