part of 'shop_profile_list_cubit.dart';

abstract class ShopProfileListState extends Equatable {
  const ShopProfileListState();
}

class ShopProfileListInitial extends ShopProfileListState {
  @override
  List<Object> get props => [];
}

class ShopProfileListLoading extends ShopProfileListState {
  @override
  List<Object?> get props => [];
}

class ShopProfileListEmpty extends ShopProfileListState {
  @override
  List<Object> get props => [];
}

class ShopProfileListLoaded extends ShopProfileListState {
  final List<ShopProfileEntity> shopProfileList;

  const ShopProfileListLoaded({required this.shopProfileList});

  @override
  List<Object> get props => [shopProfileList];
}

class ShopProfileListLoadingFailed extends ShopProfileListState {
  final String message;

  const ShopProfileListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
