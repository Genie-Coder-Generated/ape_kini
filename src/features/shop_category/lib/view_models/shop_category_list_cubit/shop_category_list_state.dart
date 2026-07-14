part of 'shop_category_list_cubit.dart';

abstract class ShopCategoryListState extends Equatable {
  const ShopCategoryListState();
}

class ShopCategoryListInitial extends ShopCategoryListState {
  @override
  List<Object> get props => [];
}

class ShopCategoryListLoading extends ShopCategoryListState {
  @override
  List<Object?> get props => [];
}

class ShopCategoryListEmpty extends ShopCategoryListState {
  @override
  List<Object> get props => [];
}

class ShopCategoryListLoaded extends ShopCategoryListState {
  final List<ShopCategoryEntity> shopCategoryList;

  const ShopCategoryListLoaded({required this.shopCategoryList});

  @override
  List<Object> get props => [shopCategoryList];
}

class ShopCategoryListLoadingFailed extends ShopCategoryListState {
  final String message;

  const ShopCategoryListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
