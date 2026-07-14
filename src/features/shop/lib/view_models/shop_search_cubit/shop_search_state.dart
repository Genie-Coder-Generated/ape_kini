part of 'shop_search_cubit.dart';

abstract class ShopSearchState extends Equatable {
  const ShopSearchState();
}

class ShopSearchInitial extends ShopSearchState {
  @override
  List<Object> get props => [];
}

class ShopSearchListLoaded extends ShopSearchState {
  final List<ShopEntity> shopSearchList;

  const ShopSearchListLoaded({required this.shopSearchList});

  @override
  List<Object> get props => [shopSearchList];
}
