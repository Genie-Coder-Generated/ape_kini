part of 'shop_category_selection_cubit.dart';

abstract class ShopCategorySelectionState extends Equatable {
  const ShopCategorySelectionState();
}

class ShopCategorySelectInitial extends ShopCategorySelectionState {
  @override
  List<Object> get props => [];
}

class ShopCategorySelected extends ShopCategorySelectionState {
  final ShopCategoryEntity shopCategoryEntity;

  const ShopCategorySelected(this.shopCategoryEntity);

  @override
  List<Object> get props => [shopCategoryEntity];
}

class ShopCategoryUnSelect extends ShopCategorySelectionState {
  @override
  List<Object> get props => [];
}
