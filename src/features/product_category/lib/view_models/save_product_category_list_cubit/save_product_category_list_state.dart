part of 'save_product_category_list_cubit.dart';

abstract class SaveProductCategoryListState extends Equatable {
  const SaveProductCategoryListState();
}

class SaveProductCategoryListInitial extends SaveProductCategoryListState {
  @override
  List<Object> get props => [];
}

class ProductCategorySaving extends SaveProductCategoryListState {
  @override
  List<Object?> get props => [];
}

class ProductCategorySaved extends SaveProductCategoryListState {
  final String? productCategoryId;

  const ProductCategorySaved({this.productCategoryId});
  @override
  List<Object?> get props => [productCategoryId];
}

class ProductCategoryListSaving extends SaveProductCategoryListState {
  @override
  List<Object?> get props => [];
}

class ProductCategoryListSaved extends SaveProductCategoryListState {
  @override
  List<Object?> get props => [];
}

class ProductCategorySavingFailed extends SaveProductCategoryListState {
  final String message;

  const ProductCategorySavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ProductCategorySubmissionFailed extends SaveProductCategoryListState {
  final String message;

  const ProductCategorySubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
