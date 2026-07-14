part of 'selling_unit_revenue_selection_cubit.dart';

abstract class SellingUnitRevenueSelectionState extends Equatable {
  const SellingUnitRevenueSelectionState();
}

class SellingUnitRevenueSelectInitial extends SellingUnitRevenueSelectionState {
  @override
  List<Object> get props => [];
}

class SellingUnitRevenueSelected extends SellingUnitRevenueSelectionState {
  final SellingUnitRevenueEntity sellingUnitRevenueEntity;

  const SellingUnitRevenueSelected(this.sellingUnitRevenueEntity);

  @override
  List<Object> get props => [sellingUnitRevenueEntity];
}

class SellingUnitRevenueUnSelect extends SellingUnitRevenueSelectionState {
  @override
  List<Object> get props => [];
}
