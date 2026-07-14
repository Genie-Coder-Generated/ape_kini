part of 'product_sub_category_selection_cubit.dart';

abstract class ProductSubCategorySelectionState extends Equatable {
  const ProductSubCategorySelectionState();
}

class ProductSubCategorySelectInitial extends ProductSubCategorySelectionState {
  @override
  List<Object> get props => [];
}

class ProductSubCategorySelected extends ProductSubCategorySelectionState {
  final ProductSubCategoryEntity productSubCategoryEntity;

  const ProductSubCategorySelected(this.productSubCategoryEntity);

  @override
  List<Object> get props => [productSubCategoryEntity];
}

class ProductSubCategoryUnSelect extends ProductSubCategorySelectionState {
  @override
  List<Object> get props => [];
}
