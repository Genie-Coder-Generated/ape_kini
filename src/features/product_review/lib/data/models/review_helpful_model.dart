import 'package:json_annotation/json_annotation.dart';
import 'package:product_review/domain/entities/review_helpful_entity.dart';
// import 'package:product_review/product_review.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate ProductReview entity from json and to json
part 'review_helpful_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReviewHelpfulModel extends ReviewHelpfulEntity {
  const ReviewHelpfulModel({
    super.userId,
    super.isHelpful,
    super.markedAt,
  });

  factory ReviewHelpfulModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewHelpfulModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ReviewHelpfulModelToJson(this);
}
