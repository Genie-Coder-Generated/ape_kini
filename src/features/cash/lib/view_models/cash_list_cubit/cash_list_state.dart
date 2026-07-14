part of 'cash_list_cubit.dart';

abstract class CashListState extends Equatable {
  const CashListState();
}

class CashListInitial extends CashListState {
  @override
  List<Object> get props => [];
}

class CashListLoading extends CashListState {
  @override
  List<Object?> get props => [];
}

class CashListEmpty extends CashListState {
  @override
  List<Object> get props => [];
}

class CashListLoaded extends CashListState {
  final List<CashEntity> cashList;

  const CashListLoaded({required this.cashList});

  @override
  List<Object> get props => [cashList];
}

class CashListLoadingFailed extends CashListState {
  final String message;

  const CashListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
