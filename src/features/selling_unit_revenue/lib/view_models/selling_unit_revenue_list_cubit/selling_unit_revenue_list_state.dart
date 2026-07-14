part of 'selling_unit_revenue_list_cubit.dart';

abstract class SellingUnitRevenueListState extends Equatable {
  const SellingUnitRevenueListState();
}

class SellingUnitRevenueListInitial extends SellingUnitRevenueListState {
  @override
  List<Object> get props => [];
}

class SellingUnitRevenueListLoading extends SellingUnitRevenueListState {
  @override
  List<Object?> get props => [];
}

class SellingUnitRevenueListEmpty extends SellingUnitRevenueListState {
  @override
  List<Object> get props => [];
}

class SellingUnitRevenueListLoaded extends SellingUnitRevenueListState {
  final List<SellingUnitRevenueEntity> sellingUnitRevenueList;

  const SellingUnitRevenueListLoaded({required this.sellingUnitRevenueList});

  @override
  List<Object> get props => [sellingUnitRevenueList];
}

class SellingUnitRevenueListLoadingFailed extends SellingUnitRevenueListState {
  final String message;

  const SellingUnitRevenueListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
