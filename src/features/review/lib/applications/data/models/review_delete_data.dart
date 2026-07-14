import 'package:equatable/equatable.dart';

class ReviewDeleteData extends Equatable {
  final String reviewId;

  final String shopId;
  final String productId;
  final String? imgUrl;

  const ReviewDeleteData(
      {required this.reviewId,
      required this.shopId,
      required this.productId,
      this.imgUrl});

  @override
  List<Object?> get props => [reviewId, shopId, productId, imgUrl];
}
