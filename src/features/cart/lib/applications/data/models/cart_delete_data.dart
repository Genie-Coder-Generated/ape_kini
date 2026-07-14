import 'package:equatable/equatable.dart';

class CartDeleteData extends Equatable {
  final String cartId;

  final String? imgUrl;

  const CartDeleteData({required this.cartId, this.imgUrl});

  @override
  List<Object?> get props => [cartId, imgUrl];
}
