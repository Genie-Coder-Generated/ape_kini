import 'package:product_review/data/models/review_helpful_model.dart';
import 'package:product_review/domain/entities/review_helpful_entity.dart';

extension ReviewHelpfulModelToEntity on ReviewHelpfulModel {
  ReviewHelpfulEntity toEntity() {
    return ReviewHelpfulEntity(
        userId: userId, isHelpful: isHelpful, markedAt: markedAt);
  }
}

extension ReviewHelpfulEntityToModel on ReviewHelpfulEntity {
  ReviewHelpfulModel toModel() {
    return ReviewHelpfulModel(
        userId: userId, isHelpful: isHelpful, markedAt: markedAt);
  }
}
