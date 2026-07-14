part of 'save_withdrawal_request_list_cubit.dart';

abstract class SaveWithdrawalRequestListState extends Equatable {
  const SaveWithdrawalRequestListState();
}

class SaveWithdrawalRequestListInitial extends SaveWithdrawalRequestListState {
  @override
  List<Object> get props => [];
}

class WithdrawalRequestSaving extends SaveWithdrawalRequestListState {
  @override
  List<Object?> get props => [];
}

class WithdrawalRequestSaved extends SaveWithdrawalRequestListState {
  final String? withdrawalRequestId;

  const WithdrawalRequestSaved({this.withdrawalRequestId});
  @override
  List<Object?> get props => [withdrawalRequestId];
}

class WithdrawalRequestListSaving extends SaveWithdrawalRequestListState {
  @override
  List<Object?> get props => [];
}

class WithdrawalRequestListSaved extends SaveWithdrawalRequestListState {
  @override
  List<Object?> get props => [];
}

class WithdrawalRequestSavingFailed extends SaveWithdrawalRequestListState {
  final String message;

  const WithdrawalRequestSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class WithdrawalRequestSubmissionFailed extends SaveWithdrawalRequestListState {
  final String message;

  const WithdrawalRequestSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
