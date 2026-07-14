part of 'save_revenue_list_cubit.dart';

abstract class SaveRevenueListState extends Equatable {
  const SaveRevenueListState();
}

class SaveRevenueListInitial extends SaveRevenueListState {
  @override
  List<Object> get props => [];
}

class RevenueSaving extends SaveRevenueListState {
  @override
  List<Object?> get props => [];
}

class RevenueSaved extends SaveRevenueListState {
  final String? revenueId;

  const RevenueSaved({this.revenueId});
  @override
  List<Object?> get props => [revenueId];
}

class RevenueListSaving extends SaveRevenueListState {
  @override
  List<Object?> get props => [];
}

class RevenueListSaved extends SaveRevenueListState {
  @override
  List<Object?> get props => [];
}

class RevenueSavingFailed extends SaveRevenueListState {
  final String message;

  const RevenueSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class RevenueSubmissionFailed extends SaveRevenueListState {
  final String message;

  const RevenueSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
