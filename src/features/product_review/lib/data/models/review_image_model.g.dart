// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_image_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewImageModel _$ReviewImageModelFromJson(Map<String, dynamic> json) =>
    ReviewImageModel(
      imageUrl: json['imageUrl'] as String?,
      caption: json['caption'] as String?,
    );

Map<String, dynamic> _$ReviewImageModelToJson(ReviewImageModel instance) =>
    <String, dynamic>{
      'imageUrl': ?instance.imageUrl,
      'caption': ?instance.caption,
    };
