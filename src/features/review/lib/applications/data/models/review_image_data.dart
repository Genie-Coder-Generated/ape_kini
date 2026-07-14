import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:review/domain/entities/review_entity.dart';

class ReviewImageData extends Equatable {
  final String? reviewId;
  final String shopId;
  final String productId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const ReviewImageData({
    this.reviewId,
    required this.shopId,
    required this.productId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props =>
      [reviewId, shopId, productId, pickedFile, onProgress];
}
