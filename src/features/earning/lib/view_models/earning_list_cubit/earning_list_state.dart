part of 'earning_list_cubit.dart';

abstract class EarningListState extends Equatable {
  const EarningListState();
}

class EarningListInitial extends EarningListState {
  @override
  List<Object> get props => [];
}

class EarningListLoading extends EarningListState {
  @override
  List<Object?> get props => [];
}

class EarningListEmpty extends EarningListState {
  @override
  List<Object> get props => [];
}

class EarningListLoaded extends EarningListState {
  final List<EarningEntity> earningList;

  const EarningListLoaded({required this.earningList});

  @override
  List<Object> get props => [earningList];
}

class EarningListLoadingFailed extends EarningListState {
  final String message;

  const EarningListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
