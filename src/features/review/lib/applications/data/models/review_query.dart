import 'package:equatable/equatable.dart';

class ReviewQuery extends Equatable {
  final String? reviewId;

  final String? shopId;
  final String? productId;

  const ReviewQuery({
    this.reviewId,
    this.shopId,
    this.productId,
  });

  @override
  List<Object?> get props => [
        reviewId,
        shopId,
        productId,
      ];
}
