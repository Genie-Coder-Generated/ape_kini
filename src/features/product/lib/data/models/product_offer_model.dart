import 'package:json_annotation/json_annotation.dart';
import 'package:product/domain/entities/product_offer_entity.dart';
// import 'package:product/product.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Product entity from json and to json
part 'product_offer_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductOfferModel extends ProductOfferEntity {
  const ProductOfferModel({
    super.id,
    super.minUnitsToBuy,
    super.freeUnits,
    super.startDate,
    super.endDate,
    super.productId,
    super.productName,
    super.productImage,
    super.title,
    super.description,
  });

  factory ProductOfferModel.fromJson(Map<String, dynamic> json) =>
      _$ProductOfferModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProductOfferModelToJson(this);
}
