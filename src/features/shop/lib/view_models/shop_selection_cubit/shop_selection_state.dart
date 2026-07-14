part of 'shop_selection_cubit.dart';

abstract class ShopSelectionState extends Equatable {
  const ShopSelectionState();
}

class ShopSelectInitial extends ShopSelectionState {
  @override
  List<Object> get props => [];
}

class ShopSelected extends ShopSelectionState {
  final ShopEntity shopEntity;

  const ShopSelected(this.shopEntity);

  @override
  List<Object> get props => [shopEntity];
}

class ShopUnSelect extends ShopSelectionState {
  @override
  List<Object> get props => [];
}
