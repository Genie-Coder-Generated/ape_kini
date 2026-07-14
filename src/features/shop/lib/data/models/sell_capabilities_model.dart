import 'package:json_annotation/json_annotation.dart';
import 'package:shop/domain/entities/sell_capabilities_entity.dart';
// import 'package:shop/shop.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Shop entity from json and to json
part 'sell_capabilities_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellCapabilitiesModel extends SellCapabilitiesEntity {
  const SellCapabilitiesModel({
    super.canSellRetail,
    super.canSellWholesale,
    super.canSupply,
  });

  factory SellCapabilitiesModel.fromJson(Map<String, dynamic> json) =>
      _$SellCapabilitiesModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SellCapabilitiesModelToJson(this);
}
