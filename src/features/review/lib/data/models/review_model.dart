import 'package:product_review/data/enums/review_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:review/domain/entities/review_entity.dart';
// import 'package:review/review.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Review entity from json and to json
part 'review_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReviewModel extends ReviewEntity {
  const ReviewModel({
    super.images,
    super.id,
    super.title,
    super.helpfulCount,
    super.rating,
    super.createdAt,
    super.customer,
    super.reviewStatus,
    super.comment,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ReviewModelToJson(this);
}
