import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:withdrawal_request/withdrawal_request.dart';
import 'package:withdrawal_request/applications/managers/withdrawal_request_data_manager.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_form_data.dart';

// WithdrawalRequest save list item state
part 'save_withdrawal_request_list_state.dart';

// Start WithdrawalRequest Save List Item Cubit from here
class SaveWithdrawalRequestListCubit
    extends Cubit<SaveWithdrawalRequestListState> {
  SaveWithdrawalRequestListCubit({
    required this.withdrawalRequestDataManager,
  }) : super(SaveWithdrawalRequestListInitial());

  final WithdrawalRequestDataManager withdrawalRequestDataManager;

  Future<void> saveWithdrawalRequests(
      {required List<WithdrawalRequestEntity> withdrawalRequests}) async {
    emit(WithdrawalRequestListSaving());

    for (var withdrawalRequestEntity in withdrawalRequests) {
      emit(WithdrawalRequestSaving());

      final WithdrawalRequestFormData withdrawalRequestFormData =
          WithdrawalRequestFormData(
        withdrawalRequestEntity: withdrawalRequestEntity,
      );

      withdrawalRequestDataManager.saveWithdrawalRequestInfo(
          withdrawalRequestFormData: withdrawalRequestFormData);
    }

    emit(WithdrawalRequestListSaved());
  }
}
