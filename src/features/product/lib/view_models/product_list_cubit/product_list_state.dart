part of 'product_list_cubit.dart';

abstract class ProductListState extends Equatable {
  const ProductListState();
}

class ProductListInitial extends ProductListState {
  @override
  List<Object> get props => [];
}

class ProductListLoading extends ProductListState {
  @override
  List<Object?> get props => [];
}

class ProductListEmpty extends ProductListState {
  @override
  List<Object> get props => [];
}

class ProductListLoaded extends ProductListState {
  final List<ProductEntity> productList;

  const ProductListLoaded({required this.productList});

  @override
  List<Object> get props => [productList];
}

class ProductListLoadingFailed extends ProductListState {
  final String message;

  const ProductListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
