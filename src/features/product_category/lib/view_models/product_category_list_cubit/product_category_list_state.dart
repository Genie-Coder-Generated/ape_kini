part of 'product_category_list_cubit.dart';

abstract class ProductCategoryListState extends Equatable {
  const ProductCategoryListState();
}

class ProductCategoryListInitial extends ProductCategoryListState {
  @override
  List<Object> get props => [];
}

class ProductCategoryListLoading extends ProductCategoryListState {
  @override
  List<Object?> get props => [];
}

class ProductCategoryListEmpty extends ProductCategoryListState {
  @override
  List<Object> get props => [];
}

class ProductCategoryListLoaded extends ProductCategoryListState {
  final List<ProductCategoryEntity> productCategoryList;

  const ProductCategoryListLoaded({required this.productCategoryList});

  @override
  List<Object> get props => [productCategoryList];
}

class ProductCategoryListLoadingFailed extends ProductCategoryListState {
  final String message;

  const ProductCategoryListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
