// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_helpful_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewHelpfulEntity _$ReviewHelpfulEntityFromJson(Map<String, dynamic> json) =>
    ReviewHelpfulEntity(
      userId: json['userId'] as String?,
      isHelpful: json['isHelpful'] as bool? ?? true,
      markedAt: json['markedAt'] == null
          ? null
          : DateTime.parse(json['markedAt'] as String),
    );

Map<String, dynamic> _$ReviewHelpfulEntityToJson(
  ReviewHelpfulEntity instance,
) => <String, dynamic>{
  'userId': ?instance.userId,
  'isHelpful': ?instance.isHelpful,
  'markedAt': ?instance.markedAt?.toIso8601String(),
};
