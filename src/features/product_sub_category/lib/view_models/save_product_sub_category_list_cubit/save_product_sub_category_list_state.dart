part of 'save_product_sub_category_list_cubit.dart';

abstract class SaveProductSubCategoryListState extends Equatable {
  const SaveProductSubCategoryListState();
}

class SaveProductSubCategoryListInitial
    extends SaveProductSubCategoryListState {
  @override
  List<Object> get props => [];
}

class ProductSubCategorySaving extends SaveProductSubCategoryListState {
  @override
  List<Object?> get props => [];
}

class ProductSubCategorySaved extends SaveProductSubCategoryListState {
  final String? productSubCategoryId;

  const ProductSubCategorySaved({this.productSubCategoryId});
  @override
  List<Object?> get props => [productSubCategoryId];
}

class ProductSubCategoryListSaving extends SaveProductSubCategoryListState {
  @override
  List<Object?> get props => [];
}

class ProductSubCategoryListSaved extends SaveProductSubCategoryListState {
  @override
  List<Object?> get props => [];
}

class ProductSubCategorySavingFailed extends SaveProductSubCategoryListState {
  final String message;

  const ProductSubCategorySavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ProductSubCategorySubmissionFailed
    extends SaveProductSubCategoryListState {
  final String message;

  const ProductSubCategorySubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
