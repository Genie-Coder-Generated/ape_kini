import 'package:product_review/data/enums/review_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:review/review.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate Review entity from json and to json
part 'review_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReviewEntity extends Equatable {
  // todo! create your required fields

  final List<String>? images;

  final String? id;

  final String? title;

  @JsonKey(defaultValue: 0)
  final int? helpfulCount;

  @JsonKey(defaultValue: 0)
  final double? rating;

  final DateTime? createdAt;

  final ProfileEntity? customer;

  final ReviewStatus? reviewStatus;

  final String? comment;

  const ReviewEntity({
    this.images,
    this.id,
    this.title,
    this.helpfulCount,
    this.rating,
    this.createdAt,
    this.customer,
    this.reviewStatus,
    this.comment,
  });

  ReviewEntity copyWith({
    List<String>? images,
    String? id,
    String? title,
    int? helpfulCount,
    double? rating,
    DateTime? createdAt,
    ProfileEntity? customer,
    ReviewStatus? reviewStatus,
    String? comment,
  }) {
    return ReviewEntity(
      images: images ?? this.images,
      id: id ?? this.id,
      title: title ?? this.title,
      helpfulCount: helpfulCount ?? this.helpfulCount,
      rating: rating ?? this.rating,
      createdAt: createdAt ?? this.createdAt,
      customer: customer ?? this.customer,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      comment: comment ?? this.comment,
    );
  }

  ReviewEntity copyWithImageInfo({
    required ReviewEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      images: [fileResponseEntity?.imgUrl ?? ''],
      id: fileResponseEntity?.fileName,
    );
  }

  factory ReviewEntity.fromJson(Map<String, dynamic> json) =>
      _$ReviewEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewEntityToJson(this);

  @override
  List<Object?> get props => [
        images,
        id,
        title,
        helpfulCount,
        rating,
        createdAt,
        customer,
        reviewStatus,
        comment,
      ];
}
