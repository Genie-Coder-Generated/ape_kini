part of 'save_cash_list_cubit.dart';

abstract class SaveCashListState extends Equatable {
  const SaveCashListState();
}

class SaveCashListInitial extends SaveCashListState {
  @override
  List<Object> get props => [];
}

class CashSaving extends SaveCashListState {
  @override
  List<Object?> get props => [];
}

class CashSaved extends SaveCashListState {
  final String? cashId;

  const CashSaved({this.cashId});
  @override
  List<Object?> get props => [cashId];
}

class CashListSaving extends SaveCashListState {
  @override
  List<Object?> get props => [];
}

class CashListSaved extends SaveCashListState {
  @override
  List<Object?> get props => [];
}

class CashSavingFailed extends SaveCashListState {
  final String message;

  const CashSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class CashSubmissionFailed extends SaveCashListState {
  final String message;

  const CashSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
