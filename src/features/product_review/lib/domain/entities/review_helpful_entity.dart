import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product_review/product_review.dart';

// Auto generate ProductReview entity from json and to json
part 'review_helpful_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReviewHelpfulEntity extends Equatable {
  // todo! create your required fields

  final String? userId;

  @JsonKey(defaultValue: true)
  final bool? isHelpful;

  final DateTime? markedAt;

  const ReviewHelpfulEntity({
    this.userId,
    this.isHelpful,
    this.markedAt,
  });

  ReviewHelpfulEntity copyWith({
    String? userId,
    bool? isHelpful,
    DateTime? markedAt,
  }) {
    return ReviewHelpfulEntity(
      userId: userId ?? this.userId,
      isHelpful: isHelpful ?? this.isHelpful,
      markedAt: markedAt ?? this.markedAt,
    );
  }

  factory ReviewHelpfulEntity.fromJson(Map<String, dynamic> json) =>
      _$ReviewHelpfulEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewHelpfulEntityToJson(this);

  @override
  List<Object?> get props => [
        userId,
        isHelpful,
        markedAt,
      ];
}
