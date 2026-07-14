part of 'product_revenue_selection_cubit.dart';

abstract class ProductRevenueSelectionState extends Equatable {
  const ProductRevenueSelectionState();
}

class ProductRevenueSelectInitial extends ProductRevenueSelectionState {
  @override
  List<Object> get props => [];
}

class ProductRevenueSelected extends ProductRevenueSelectionState {
  final ProductRevenueEntity productRevenueEntity;

  const ProductRevenueSelected(this.productRevenueEntity);

  @override
  List<Object> get props => [productRevenueEntity];
}

class ProductRevenueUnSelect extends ProductRevenueSelectionState {
  @override
  List<Object> get props => [];
}
