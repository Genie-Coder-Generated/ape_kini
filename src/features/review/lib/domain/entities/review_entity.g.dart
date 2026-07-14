// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewEntity _$ReviewEntityFromJson(
  Map<String, dynamic> json,
) =>
    ReviewEntity(
      images: json['images'] as List<String>?,
      id: json['id'] as String?,
      title: json['title'] as String?,
      helpfulCount: json['helpfulCount'] as int?,
      rating: json['rating'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      customer: json['customer'] == null
          ? null
          : ProfileEntity.fromJson(
              json['customer'] as Map<String, dynamic>,
            ),
      reviewStatus: json['reviewStatus'] as ReviewStatus?,
      comment: json['comment'] as String?,
    );

Map<String, dynamic> _$ReviewEntityToJson(
  ReviewEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('images', instance.images);

  writeNotNull('id', instance.id);

  writeNotNull('title', instance.title);

  writeNotNull('helpfulCount', instance.helpfulCount);

  writeNotNull('rating', instance.rating);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('customer', instance.customer);

  writeNotNull('reviewStatus', instance.reviewStatus);

  writeNotNull('comment', instance.comment);

  return val;
}
