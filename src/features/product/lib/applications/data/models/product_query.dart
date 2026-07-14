import 'package:equatable/equatable.dart';

class ProductQuery extends Equatable {
  final String? productId;

  final String? shopId;

  const ProductQuery({
    this.productId,
    this.shopId,
  });

  @override
  List<Object?> get props => [
        productId,
        shopId,
      ];
}
