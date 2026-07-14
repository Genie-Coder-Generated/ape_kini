part of 'product_sub_category_list_cubit.dart';

abstract class ProductSubCategoryListState extends Equatable {
  const ProductSubCategoryListState();
}

class ProductSubCategoryListInitial extends ProductSubCategoryListState {
  @override
  List<Object> get props => [];
}

class ProductSubCategoryListLoading extends ProductSubCategoryListState {
  @override
  List<Object?> get props => [];
}

class ProductSubCategoryListEmpty extends ProductSubCategoryListState {
  @override
  List<Object> get props => [];
}

class ProductSubCategoryListLoaded extends ProductSubCategoryListState {
  final List<ProductSubCategoryEntity> productSubCategoryList;

  const ProductSubCategoryListLoaded({required this.productSubCategoryList});

  @override
  List<Object> get props => [productSubCategoryList];
}

class ProductSubCategoryListLoadingFailed extends ProductSubCategoryListState {
  final String message;

  const ProductSubCategoryListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
