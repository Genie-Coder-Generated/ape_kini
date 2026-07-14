part of 'shop_profile_selection_cubit.dart';

abstract class ShopProfileSelectionState extends Equatable {
  const ShopProfileSelectionState();
}

class ShopProfileSelectInitial extends ShopProfileSelectionState {
  @override
  List<Object> get props => [];
}

class ShopProfileSelected extends ShopProfileSelectionState {
  final ShopProfileEntity shopProfileEntity;

  const ShopProfileSelected(this.shopProfileEntity);

  @override
  List<Object> get props => [shopProfileEntity];
}

class ShopProfileUnSelect extends ShopProfileSelectionState {
  @override
  List<Object> get props => [];
}
