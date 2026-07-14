import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/view_models/withdrawal_request_selection_cubit/withdrawal_request_selection_cubit.dart';

extension WithdrawalRequestSelectionExtension
    on WithdrawalRequestSelectionCubit {
  WithdrawalRequestEntity? get selectedWithdrawalRequest {
    final state = this.state;
    return state is WithdrawalRequestSelected
        ? state.withdrawalRequestEntity
        : null;
  }
}
