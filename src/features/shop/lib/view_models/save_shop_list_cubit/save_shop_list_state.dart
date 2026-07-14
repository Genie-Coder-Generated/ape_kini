part of 'save_shop_list_cubit.dart';

abstract class SaveShopListState extends Equatable {
  const SaveShopListState();
}

class SaveShopListInitial extends SaveShopListState {
  @override
  List<Object> get props => [];
}

class ShopSaving extends SaveShopListState {
  @override
  List<Object?> get props => [];
}

class ShopSaved extends SaveShopListState {
  final String? shopId;

  const ShopSaved({this.shopId});
  @override
  List<Object?> get props => [shopId];
}

class ShopListSaving extends SaveShopListState {
  @override
  List<Object?> get props => [];
}

class ShopListSaved extends SaveShopListState {
  @override
  List<Object?> get props => [];
}

class ShopSavingFailed extends SaveShopListState {
  final String message;

  const ShopSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ShopSubmissionFailed extends SaveShopListState {
  final String message;

  const ShopSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
