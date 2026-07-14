import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shop/shop.dart';

// Auto generate Shop entity from json and to json
part 'sell_capabilities_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellCapabilitiesEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: true)
  final bool? canSellRetail;

  @JsonKey(defaultValue: true)
  final bool? canSellWholesale;

  @JsonKey(defaultValue: true)
  final bool? canSupply;

  const SellCapabilitiesEntity({
    this.canSellRetail,
    this.canSellWholesale,
    this.canSupply,
  });

  SellCapabilitiesEntity copyWith({
    bool? canSellRetail,
    bool? canSellWholesale,
    bool? canSupply,
  }) {
    return SellCapabilitiesEntity(
      canSellRetail: canSellRetail ?? this.canSellRetail,
      canSellWholesale: canSellWholesale ?? this.canSellWholesale,
      canSupply: canSupply ?? this.canSupply,
    );
  }

  factory SellCapabilitiesEntity.fromJson(Map<String, dynamic> json) =>
      _$SellCapabilitiesEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SellCapabilitiesEntityToJson(this);

  @override
  List<Object?> get props => [
        canSellRetail,
        canSellWholesale,
        canSupply,
      ];
}
