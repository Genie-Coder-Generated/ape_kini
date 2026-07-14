part of 'revenue_search_cubit.dart';

abstract class RevenueSearchState extends Equatable {
  const RevenueSearchState();
}

class RevenueSearchInitial extends RevenueSearchState {
  @override
  List<Object> get props => [];
}

class RevenueSearchListLoaded extends RevenueSearchState {
  final List<RevenueEntity> revenueSearchList;

  const RevenueSearchListLoaded({required this.revenueSearchList});

  @override
  List<Object> get props => [revenueSearchList];
}
