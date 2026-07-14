import 'package:json_annotation/json_annotation.dart';
import 'package:product_review/domain/entities/review_image_entity.dart';
// import 'package:product_review/product_review.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate ProductReview entity from json and to json
part 'review_image_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReviewImageModel extends ReviewImageEntity {
  const ReviewImageModel({
    super.imageUrl,
    super.caption,
  });

  factory ReviewImageModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewImageModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ReviewImageModelToJson(this);
}
