import 'package:equatable/equatable.dart';
import 'package:cart/domain/entities/cart_entity.dart';

class CartFormData extends Equatable {
  final CartEntity cartEntity;

  const CartFormData({
    required this.cartEntity,
  });

  @override
  List<Object?> get props => [
        cartEntity,
      ];
}
