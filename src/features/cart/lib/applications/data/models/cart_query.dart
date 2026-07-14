import 'package:equatable/equatable.dart';

class CartQuery extends Equatable {
  final String? cartId;

  const CartQuery({
    this.cartId,
  });

  @override
  List<Object?> get props => [
        cartId,
      ];
}
