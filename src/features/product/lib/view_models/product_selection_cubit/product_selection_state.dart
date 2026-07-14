part of 'product_selection_cubit.dart';

abstract class ProductSelectionState extends Equatable {
  const ProductSelectionState();
}

class ProductSelectInitial extends ProductSelectionState {
  @override
  List<Object> get props => [];
}

class ProductSelected extends ProductSelectionState {
  final ProductEntity productEntity;

  const ProductSelected(this.productEntity);

  @override
  List<Object> get props => [productEntity];
}

class ProductUnSelect extends ProductSelectionState {
  @override
  List<Object> get props => [];
}
