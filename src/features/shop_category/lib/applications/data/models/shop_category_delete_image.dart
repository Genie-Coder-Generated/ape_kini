import 'package:equatable/equatable.dart';

class ShopCategoryDeleteImage extends Equatable {
  final String? shopCategoryId;

  final String? imgUrl;

  const ShopCategoryDeleteImage({this.shopCategoryId, this.imgUrl});

  @override
  List<Object?> get props => [shopCategoryId, imgUrl];
}
