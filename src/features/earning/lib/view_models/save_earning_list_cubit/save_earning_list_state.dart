part of 'save_earning_list_cubit.dart';

abstract class SaveEarningListState extends Equatable {
  const SaveEarningListState();
}

class SaveEarningListInitial extends SaveEarningListState {
  @override
  List<Object> get props => [];
}

class EarningSaving extends SaveEarningListState {
  @override
  List<Object?> get props => [];
}

class EarningSaved extends SaveEarningListState {
  final String? earningId;

  const EarningSaved({this.earningId});
  @override
  List<Object?> get props => [earningId];
}

class EarningListSaving extends SaveEarningListState {
  @override
  List<Object?> get props => [];
}

class EarningListSaved extends SaveEarningListState {
  @override
  List<Object?> get props => [];
}

class EarningSavingFailed extends SaveEarningListState {
  final String message;

  const EarningSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class EarningSubmissionFailed extends SaveEarningListState {
  final String message;

  const EarningSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
