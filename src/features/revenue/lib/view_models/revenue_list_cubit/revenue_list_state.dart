part of 'revenue_list_cubit.dart';

abstract class RevenueListState extends Equatable {
  const RevenueListState();
}

class RevenueListInitial extends RevenueListState {
  @override
  List<Object> get props => [];
}

class RevenueListLoading extends RevenueListState {
  @override
  List<Object?> get props => [];
}

class RevenueListEmpty extends RevenueListState {
  @override
  List<Object> get props => [];
}

class RevenueListLoaded extends RevenueListState {
  final List<RevenueEntity> revenueList;

  const RevenueListLoaded({required this.revenueList});

  @override
  List<Object> get props => [revenueList];
}

class RevenueListLoadingFailed extends RevenueListState {
  final String message;

  const RevenueListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
