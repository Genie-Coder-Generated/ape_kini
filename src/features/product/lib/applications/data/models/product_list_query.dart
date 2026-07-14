import 'package:equatable/equatable.dart';

class ProductListQuery extends Equatable {
  final String? shopId;

  const ProductListQuery({
    this.shopId,
  });

  @override
  List<Object?> get props => [
        shopId,
      ];
}
