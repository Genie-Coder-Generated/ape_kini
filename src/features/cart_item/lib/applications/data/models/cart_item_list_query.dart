import 'package:equatable/equatable.dart';

class CartItemListQuery extends Equatable {
  final String? shopId;

  const CartItemListQuery({
    this.shopId,
  });

  @override
  List<Object?> get props => [
        shopId,
      ];
}
