import 'package:equatable/equatable.dart';

class BatchListQuery extends Equatable {
  final String? shopId;
  final String? productId;

  const BatchListQuery({
    this.shopId,
    this.productId,
  });

  @override
  List<Object?> get props => [
        shopId,
        productId,
      ];
}
