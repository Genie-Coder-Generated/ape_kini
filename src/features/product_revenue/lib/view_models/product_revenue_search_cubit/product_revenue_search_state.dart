part of 'product_revenue_search_cubit.dart';

abstract class ProductRevenueSearchState extends Equatable {
  const ProductRevenueSearchState();
}

class ProductRevenueSearchInitial extends ProductRevenueSearchState {
  @override
  List<Object> get props => [];
}

class ProductRevenueSearchListLoaded extends ProductRevenueSearchState {
  final List<ProductRevenueEntity> productRevenueSearchList;

  const ProductRevenueSearchListLoaded(
      {required this.productRevenueSearchList});

  @override
  List<Object> get props => [productRevenueSearchList];
}
