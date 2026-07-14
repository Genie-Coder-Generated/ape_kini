part of 'save_shop_profile_list_cubit.dart';

abstract class SaveShopProfileListState extends Equatable {
  const SaveShopProfileListState();
}

class SaveShopProfileListInitial extends SaveShopProfileListState {
  @override
  List<Object> get props => [];
}

class ShopProfileSaving extends SaveShopProfileListState {
  @override
  List<Object?> get props => [];
}

class ShopProfileSaved extends SaveShopProfileListState {
  final String? shopProfileId;

  const ShopProfileSaved({this.shopProfileId});
  @override
  List<Object?> get props => [shopProfileId];
}

class ShopProfileListSaving extends SaveShopProfileListState {
  @override
  List<Object?> get props => [];
}

class ShopProfileListSaved extends SaveShopProfileListState {
  @override
  List<Object?> get props => [];
}

class ShopProfileSavingFailed extends SaveShopProfileListState {
  final String message;

  const ShopProfileSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ShopProfileSubmissionFailed extends SaveShopProfileListState {
  final String message;

  const ShopProfileSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
