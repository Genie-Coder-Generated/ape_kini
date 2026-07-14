part of 'withdrawal_request_list_cubit.dart';

abstract class WithdrawalRequestListState extends Equatable {
  const WithdrawalRequestListState();
}

class WithdrawalRequestListInitial extends WithdrawalRequestListState {
  @override
  List<Object> get props => [];
}

class WithdrawalRequestListLoading extends WithdrawalRequestListState {
  @override
  List<Object?> get props => [];
}

class WithdrawalRequestListEmpty extends WithdrawalRequestListState {
  @override
  List<Object> get props => [];
}

class WithdrawalRequestListLoaded extends WithdrawalRequestListState {
  final List<WithdrawalRequestEntity> withdrawalRequestList;

  const WithdrawalRequestListLoaded({required this.withdrawalRequestList});

  @override
  List<Object> get props => [withdrawalRequestList];
}

class WithdrawalRequestListLoadingFailed extends WithdrawalRequestListState {
  final String message;

  const WithdrawalRequestListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
