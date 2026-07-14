import 'package:equatable/equatable.dart';

class ReviewListQuery extends Equatable {
  final String? shopId;
  final String? productId;

  const ReviewListQuery({
    this.shopId,
    this.productId,
  });

  @override
  List<Object?> get props => [
        shopId,
        productId,
      ];
}
