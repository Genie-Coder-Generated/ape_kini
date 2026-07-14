import 'package:shop_category/data/enums/business_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shop_category/shop_category.dart';

// Auto generate ShopCategory entity from json and to json
part 'shop_category_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShopCategoryEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? imgUrl;

  final String? name;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final BusinessType? businessType;

  const ShopCategoryEntity({
    this.id,
    this.imgUrl,
    this.name,
    this.createdAt,
    this.updatedAt,
    this.businessType,
  });

  ShopCategoryEntity copyWith({
    String? id,
    String? imgUrl,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
    BusinessType? businessType,
  }) {
    return ShopCategoryEntity(
      id: id ?? this.id,
      imgUrl: imgUrl ?? this.imgUrl,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      businessType: businessType ?? this.businessType,
    );
  }

  ShopCategoryEntity copyWithImageInfo({
    required ShopCategoryEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      imgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory ShopCategoryEntity.fromJson(Map<String, dynamic> json) =>
      _$ShopCategoryEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ShopCategoryEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        imgUrl,
        name,
        createdAt,
        updatedAt,
        businessType,
      ];
}
