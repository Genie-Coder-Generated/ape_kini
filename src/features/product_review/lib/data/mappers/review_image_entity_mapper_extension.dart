import 'package:product_review/data/models/review_image_model.dart';
import 'package:product_review/domain/entities/review_image_entity.dart';

extension ReviewImageModelToEntity on ReviewImageModel {
  ReviewImageEntity toEntity() {
    return ReviewImageEntity(imageUrl: imageUrl, caption: caption);
  }
}

extension ReviewImageEntityToModel on ReviewImageEntity {
  ReviewImageModel toModel() {
    return ReviewImageModel(imageUrl: imageUrl, caption: caption);
  }
}
