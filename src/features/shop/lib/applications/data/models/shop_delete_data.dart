import 'package:equatable/equatable.dart';

class ShopDeleteData extends Equatable {
  final String shopId;

  final String? imgUrl;

  const ShopDeleteData({required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [shopId, imgUrl];
}
