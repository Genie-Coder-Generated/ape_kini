import 'package:withdrawal_request/applications/data/models/withdrawal_request_delete_data.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_form_data.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';

import 'i_builder/i_withdrawal_request_data_builder.dart';

class WithdrawalRequestDataBuilder implements IWithdrawalRequestDataBuilder {
  const WithdrawalRequestDataBuilder();

  @override
  WithdrawalRequestFormData? buildFormData({
    required WithdrawalRequestEntity? withdrawalRequestEntity,
  }) {
    if (withdrawalRequestEntity == null) {
      return null;
    }

    return WithdrawalRequestFormData(
      withdrawalRequestEntity: withdrawalRequestEntity,
    );
  }

  @override
  WithdrawalRequestDeleteData? buildDeleteData({
    required String? withdrawalRequestId,
  }) {
    if (withdrawalRequestId == null) {
      return null;
    }

    return WithdrawalRequestDeleteData(
      withdrawalRequestId: withdrawalRequestId,
    );
  }
}
