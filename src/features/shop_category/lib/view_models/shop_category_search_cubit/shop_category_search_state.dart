part of 'shop_category_search_cubit.dart';

abstract class ShopCategorySearchState extends Equatable {
  const ShopCategorySearchState();
}

class ShopCategorySearchInitial extends ShopCategorySearchState {
  @override
  List<Object> get props => [];
}

class ShopCategorySearchListLoaded extends ShopCategorySearchState {
  final List<ShopCategoryEntity> shopCategorySearchList;

  const ShopCategorySearchListLoaded({required this.shopCategorySearchList});

  @override
  List<Object> get props => [shopCategorySearchList];
}
