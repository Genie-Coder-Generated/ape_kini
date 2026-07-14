part of 'save_product_revenue_list_cubit.dart';

abstract class SaveProductRevenueListState extends Equatable {
  const SaveProductRevenueListState();
}

class SaveProductRevenueListInitial extends SaveProductRevenueListState {
  @override
  List<Object> get props => [];
}

class ProductRevenueSaving extends SaveProductRevenueListState {
  @override
  List<Object?> get props => [];
}

class ProductRevenueSaved extends SaveProductRevenueListState {
  final String? productRevenueId;

  const ProductRevenueSaved({this.productRevenueId});
  @override
  List<Object?> get props => [productRevenueId];
}

class ProductRevenueListSaving extends SaveProductRevenueListState {
  @override
  List<Object?> get props => [];
}

class ProductRevenueListSaved extends SaveProductRevenueListState {
  @override
  List<Object?> get props => [];
}

class ProductRevenueSavingFailed extends SaveProductRevenueListState {
  final String message;

  const ProductRevenueSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ProductRevenueSubmissionFailed extends SaveProductRevenueListState {
  final String message;

  const ProductRevenueSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
