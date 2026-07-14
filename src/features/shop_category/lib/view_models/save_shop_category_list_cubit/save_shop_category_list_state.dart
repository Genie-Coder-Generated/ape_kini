part of 'save_shop_category_list_cubit.dart';

abstract class SaveShopCategoryListState extends Equatable {
  const SaveShopCategoryListState();
}

class SaveShopCategoryListInitial extends SaveShopCategoryListState {
  @override
  List<Object> get props => [];
}

class ShopCategorySaving extends SaveShopCategoryListState {
  @override
  List<Object?> get props => [];
}

class ShopCategorySaved extends SaveShopCategoryListState {
  final String? shopCategoryId;

  const ShopCategorySaved({this.shopCategoryId});
  @override
  List<Object?> get props => [shopCategoryId];
}

class ShopCategoryListSaving extends SaveShopCategoryListState {
  @override
  List<Object?> get props => [];
}

class ShopCategoryListSaved extends SaveShopCategoryListState {
  @override
  List<Object?> get props => [];
}

class ShopCategorySavingFailed extends SaveShopCategoryListState {
  final String message;

  const ShopCategorySavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ShopCategorySubmissionFailed extends SaveShopCategoryListState {
  final String message;

  const ShopCategorySubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
