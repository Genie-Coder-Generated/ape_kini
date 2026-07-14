part of 'product_category_selection_cubit.dart';

abstract class ProductCategorySelectionState extends Equatable {
  const ProductCategorySelectionState();
}

class ProductCategorySelectInitial extends ProductCategorySelectionState {
  @override
  List<Object> get props => [];
}

class ProductCategorySelected extends ProductCategorySelectionState {
  final ProductCategoryEntity productCategoryEntity;

  const ProductCategorySelected(this.productCategoryEntity);

  @override
  List<Object> get props => [productCategoryEntity];
}

class ProductCategoryUnSelect extends ProductCategorySelectionState {
  @override
  List<Object> get props => [];
}
