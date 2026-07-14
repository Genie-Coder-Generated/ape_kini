part of 'withdrawal_request_selection_cubit.dart';

abstract class WithdrawalRequestSelectionState extends Equatable {
  const WithdrawalRequestSelectionState();
}

class WithdrawalRequestSelectInitial extends WithdrawalRequestSelectionState {
  @override
  List<Object> get props => [];
}

class WithdrawalRequestSelected extends WithdrawalRequestSelectionState {
  final WithdrawalRequestEntity withdrawalRequestEntity;

  const WithdrawalRequestSelected(this.withdrawalRequestEntity);

  @override
  List<Object> get props => [withdrawalRequestEntity];
}

class WithdrawalRequestUnSelect extends WithdrawalRequestSelectionState {
  @override
  List<Object> get props => [];
}
