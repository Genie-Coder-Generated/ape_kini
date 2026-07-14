import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product_category/product_category.dart';

// Auto generate ProductCategory entity from json and to json
part 'product_category_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductCategoryEntity extends Equatable {
  // todo! create your required fields

  final String? categoryId;

  final String? id;

  final String? image;

  final String? name;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  const ProductCategoryEntity({
    this.categoryId,
    this.id,
    this.image,
    this.name,
    this.createdAt,
    this.updatedAt,
  });

  ProductCategoryEntity copyWith({
    String? categoryId,
    String? id,
    String? image,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductCategoryEntity(
      categoryId: categoryId ?? this.categoryId,
      id: id ?? this.id,
      image: image ?? this.image,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  ProductCategoryEntity copyWithImageInfo({
    required ProductCategoryEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      image: fileResponseEntity?.imgUrl,
    );
  }

  factory ProductCategoryEntity.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProductCategoryEntityToJson(this);

  @override
  List<Object?> get props => [
        categoryId,
        id,
        image,
        name,
        createdAt,
        updatedAt,
      ];
}
