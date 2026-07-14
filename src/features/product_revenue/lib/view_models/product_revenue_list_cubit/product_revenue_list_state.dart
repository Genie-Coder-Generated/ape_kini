part of 'product_revenue_list_cubit.dart';

abstract class ProductRevenueListState extends Equatable {
  const ProductRevenueListState();
}

class ProductRevenueListInitial extends ProductRevenueListState {
  @override
  List<Object> get props => [];
}

class ProductRevenueListLoading extends ProductRevenueListState {
  @override
  List<Object?> get props => [];
}

class ProductRevenueListEmpty extends ProductRevenueListState {
  @override
  List<Object> get props => [];
}

class ProductRevenueListLoaded extends ProductRevenueListState {
  final List<ProductRevenueEntity> productRevenueList;

  const ProductRevenueListLoaded({required this.productRevenueList});

  @override
  List<Object> get props => [productRevenueList];
}

class ProductRevenueListLoadingFailed extends ProductRevenueListState {
  final String message;

  const ProductRevenueListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
