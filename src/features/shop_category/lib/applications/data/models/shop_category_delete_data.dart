import 'package:equatable/equatable.dart';

class ShopCategoryDeleteData extends Equatable {
  final String shopCategoryId;

  final String? imgUrl;

  const ShopCategoryDeleteData({required this.shopCategoryId, this.imgUrl});

  @override
  List<Object?> get props => [shopCategoryId, imgUrl];
}
