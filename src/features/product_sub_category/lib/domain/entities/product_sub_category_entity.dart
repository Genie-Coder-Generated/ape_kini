import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product_sub_category/product_sub_category.dart';

// Auto generate ProductSubCategory entity from json and to json
part 'product_sub_category_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductSubCategoryEntity extends Equatable {
  // todo! create your required fields

  final String? subCategoryId;

  final String? id;

  final String? image;

  final String? name;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  const ProductSubCategoryEntity({
    this.subCategoryId,
    this.id,
    this.image,
    this.name,
    this.createdAt,
    this.updatedAt,
  });

  ProductSubCategoryEntity copyWith({
    String? subCategoryId,
    String? id,
    String? image,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductSubCategoryEntity(
      subCategoryId: subCategoryId ?? this.subCategoryId,
      id: id ?? this.id,
      image: image ?? this.image,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  ProductSubCategoryEntity copyWithImageInfo({
    required ProductSubCategoryEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      image: fileResponseEntity?.imgUrl,
    );
  }

  factory ProductSubCategoryEntity.fromJson(Map<String, dynamic> json) =>
      _$ProductSubCategoryEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProductSubCategoryEntityToJson(this);

  @override
  List<Object?> get props => [
        subCategoryId,
        id,
        image,
        name,
        createdAt,
        updatedAt,
      ];
}
