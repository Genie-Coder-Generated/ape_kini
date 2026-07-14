part of 'save_product_list_cubit.dart';

abstract class SaveProductListState extends Equatable {
  const SaveProductListState();
}

class SaveProductListInitial extends SaveProductListState {
  @override
  List<Object> get props => [];
}

class ProductSaving extends SaveProductListState {
  @override
  List<Object?> get props => [];
}

class ProductSaved extends SaveProductListState {
  final String? productId;

  const ProductSaved({this.productId});
  @override
  List<Object?> get props => [productId];
}

class ProductListSaving extends SaveProductListState {
  @override
  List<Object?> get props => [];
}

class ProductListSaved extends SaveProductListState {
  @override
  List<Object?> get props => [];
}

class ProductSavingFailed extends SaveProductListState {
  final String message;

  const ProductSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ProductSubmissionFailed extends SaveProductListState {
  final String message;

  const ProductSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
