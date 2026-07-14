part of 'save_selling_unit_revenue_list_cubit.dart';

abstract class SaveSellingUnitRevenueListState extends Equatable {
  const SaveSellingUnitRevenueListState();
}

class SaveSellingUnitRevenueListInitial
    extends SaveSellingUnitRevenueListState {
  @override
  List<Object> get props => [];
}

class SellingUnitRevenueSaving extends SaveSellingUnitRevenueListState {
  @override
  List<Object?> get props => [];
}

class SellingUnitRevenueSaved extends SaveSellingUnitRevenueListState {
  final String? sellingUnitRevenueId;

  const SellingUnitRevenueSaved({this.sellingUnitRevenueId});
  @override
  List<Object?> get props => [sellingUnitRevenueId];
}

class SellingUnitRevenueListSaving extends SaveSellingUnitRevenueListState {
  @override
  List<Object?> get props => [];
}

class SellingUnitRevenueListSaved extends SaveSellingUnitRevenueListState {
  @override
  List<Object?> get props => [];
}

class SellingUnitRevenueSavingFailed extends SaveSellingUnitRevenueListState {
  final String message;

  const SellingUnitRevenueSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class SellingUnitRevenueSubmissionFailed
    extends SaveSellingUnitRevenueListState {
  final String message;

  const SellingUnitRevenueSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
