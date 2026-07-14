// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_helpful_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewHelpfulModel _$ReviewHelpfulModelFromJson(Map<String, dynamic> json) =>
    ReviewHelpfulModel(
      userId: json['userId'] as String?,
      isHelpful: json['isHelpful'] as bool? ?? true,
      markedAt: json['markedAt'] == null
          ? null
          : DateTime.parse(json['markedAt'] as String),
    );

Map<String, dynamic> _$ReviewHelpfulModelToJson(ReviewHelpfulModel instance) =>
    <String, dynamic>{
      'userId': ?instance.userId,
      'isHelpful': ?instance.isHelpful,
      'markedAt': ?instance.markedAt?.toIso8601String(),
    };
