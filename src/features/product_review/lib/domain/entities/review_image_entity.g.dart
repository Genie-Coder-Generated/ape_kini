// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_image_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewImageEntity _$ReviewImageEntityFromJson(Map<String, dynamic> json) =>
    ReviewImageEntity(
      imageUrl: json['imageUrl'] as String?,
      caption: json['caption'] as String?,
    );

Map<String, dynamic> _$ReviewImageEntityToJson(ReviewImageEntity instance) =>
    <String, dynamic>{
      'imageUrl': ?instance.imageUrl,
      'caption': ?instance.caption,
    };
