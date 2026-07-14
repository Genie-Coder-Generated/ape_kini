import 'package:equatable/equatable.dart';

class CartItemQuery extends Equatable {
  final String? cartItemId;

  final String? shopId;

  const CartItemQuery({
    this.cartItemId,
    this.shopId,
  });

  @override
  List<Object?> get props => [
        cartItemId,
        shopId,
      ];
}
