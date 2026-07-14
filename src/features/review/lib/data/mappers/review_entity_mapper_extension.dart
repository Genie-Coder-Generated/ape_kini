import 'package:review/data/models/review_model.dart';
import 'package:review/domain/entities/review_entity.dart';

extension ReviewModelToEntity on ReviewModel {
  ReviewEntity toEntity() {
    return ReviewEntity(
        images: images,
        id: id,
        title: title,
        helpfulCount: helpfulCount,
        rating: rating,
        createdAt: createdAt,
        customer: customer,
        reviewStatus: reviewStatus,
        comment: comment);
  }
}

extension ReviewEntityToModel on ReviewEntity {
  ReviewModel toModel() {
    return ReviewModel(
        images: images,
        id: id,
        title: title,
        helpfulCount: helpfulCount,
        rating: rating,
        createdAt: createdAt,
        customer: customer,
        reviewStatus: reviewStatus,
        comment: comment);
  }
}
