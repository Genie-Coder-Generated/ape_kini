import 'package:withdrawal_request/applications/data/models/withdrawal_request_delete_data.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_form_data.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';

abstract class IWithdrawalRequestDataBuilder {
  /// Builds form data for saving or updating
  WithdrawalRequestFormData? buildFormData({
    required WithdrawalRequestEntity? withdrawalRequestEntity,
  });

  /// Builds delete request data
  WithdrawalRequestDeleteData? buildDeleteData({
    required String? withdrawalRequestId,
  });
}
