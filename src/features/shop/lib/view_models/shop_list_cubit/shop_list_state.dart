part of 'shop_list_cubit.dart';

abstract class ShopListState extends Equatable {
  const ShopListState();
}

class ShopListInitial extends ShopListState {
  @override
  List<Object> get props => [];
}

class ShopListLoading extends ShopListState {
  @override
  List<Object?> get props => [];
}

class ShopListEmpty extends ShopListState {
  @override
  List<Object> get props => [];
}

class ShopListLoaded extends ShopListState {
  final List<ShopEntity> shopList;

  const ShopListLoaded({required this.shopList});

  @override
  List<Object> get props => [shopList];
}

class ShopListLoadingFailed extends ShopListState {
  final String message;

  const ShopListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
