import 'package:support_ticket/applications/data/models/support_ticket_delete_data.dart';
import 'package:support_ticket/applications/data/models/support_ticket_form_data.dart';
import 'package:support_ticket/constants/support_ticket_txt_const.dart';
import 'package:support_ticket/domain/usecases/delete_support_ticket.dart';
import 'package:support_ticket/domain/usecases/save_support_ticket.dart';
import 'package:support_ticket/domain/usecases/update_support_ticket.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class SupportTicketDataManager {
  final SaveSupportTicket saveSupportTicket;
  final UpdateSupportTicket updateSupportTicket;
  final DeleteSupportTicket deleteSupportTicket;

  SupportTicketDataManager({
    required this.saveSupportTicket,
    required this.updateSupportTicket,
    required this.deleteSupportTicket,
  });

  Future<String?> saveSupportTicketInfo({
    required SupportTicketFormData supportTicketFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveSupportTicket(
      supportTicketFormData,
    );

    return eitherResponse.handleReport(
      successMsg: SupportTicketTxtConst.supportTicketSavedSuccessfully,
    );
  }

  Future<void> updateSupportTicketInfo({
    required SupportTicketFormData supportTicketFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateSupportTicket(
      supportTicketFormData,
    );

    eitherResponse.handleReport(
      successMsg: SupportTicketTxtConst.supportTicketUpdatedSuccessfully,
    );
  }

  Future<void> deleteSupportTicketInfo({
    required SupportTicketDeleteData supportTicketDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteSupportTicket(
      supportTicketDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: SupportTicketTxtConst.supportTicketDeletedSuccessfully,
    );
  }
}
