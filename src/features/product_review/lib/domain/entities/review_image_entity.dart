import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product_review/product_review.dart';

// Auto generate ProductReview entity from json and to json
part 'review_image_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReviewImageEntity extends Equatable {
  // todo! create your required fields

  final String? imageUrl;

  final String? caption;

  const ReviewImageEntity({
    this.imageUrl,
    this.caption,
  });

  ReviewImageEntity copyWith({
    String? imageUrl,
    String? caption,
  }) {
    return ReviewImageEntity(
      imageUrl: imageUrl ?? this.imageUrl,
      caption: caption ?? this.caption,
    );
  }

  ReviewImageEntity copyWithImageInfo({
    required ReviewImageEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      imageUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory ReviewImageEntity.fromJson(Map<String, dynamic> json) =>
      _$ReviewImageEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewImageEntityToJson(this);

  @override
  List<Object?> get props => [
        imageUrl,
        caption,
      ];
}
