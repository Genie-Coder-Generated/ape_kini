import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product/product.dart';

// Auto generate Product entity from json and to json
part 'product_offer_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductOfferEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  @JsonKey(defaultValue: 0)
  final int? minUnitsToBuy;

  @JsonKey(defaultValue: 0)
  final int? freeUnits;

  final DateTime? startDate;

  final DateTime? endDate;

  final String? productId;

  final String? productName;

  final String? productImage;

  final String? title;

  final String? description;

  const ProductOfferEntity({
    this.id,
    this.minUnitsToBuy,
    this.freeUnits,
    this.startDate,
    this.endDate,
    this.productId,
    this.productName,
    this.productImage,
    this.title,
    this.description,
  });

  ProductOfferEntity copyWith({
    String? id,
    int? minUnitsToBuy,
    int? freeUnits,
    DateTime? startDate,
    DateTime? endDate,
    String? productId,
    String? productName,
    String? productImage,
    String? title,
    String? description,
  }) {
    return ProductOfferEntity(
      id: id ?? this.id,
      minUnitsToBuy: minUnitsToBuy ?? this.minUnitsToBuy,
      freeUnits: freeUnits ?? this.freeUnits,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }

  factory ProductOfferEntity.fromJson(Map<String, dynamic> json) =>
      _$ProductOfferEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProductOfferEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        minUnitsToBuy,
        freeUnits,
        startDate,
        endDate,
        productId,
        productName,
        productImage,
        title,
        description,
      ];
}
