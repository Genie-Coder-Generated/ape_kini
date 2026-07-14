import 'package:equatable/equatable.dart';

class CartItemDeleteData extends Equatable {
  final String cartItemId;

  final String shopId;
  final String? imgUrl;

  const CartItemDeleteData(
      {required this.cartItemId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [cartItemId, shopId, imgUrl];
}
