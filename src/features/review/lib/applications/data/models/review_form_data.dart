import 'package:equatable/equatable.dart';
import 'package:review/domain/entities/review_entity.dart';

import 'package:cross_file/cross_file.dart';

class ReviewFormData extends Equatable {
  final ReviewEntity reviewEntity;

  final String shopId;
  final String productId;

  final XFile? pickedFile;

  const ReviewFormData({
    required this.reviewEntity,
    required this.shopId,
    required this.productId,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [reviewEntity, shopId, productId, pickedFile];
}
