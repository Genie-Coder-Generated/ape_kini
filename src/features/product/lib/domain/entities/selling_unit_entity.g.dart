// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selling_unit_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SellingUnitEntity _$SellingUnitEntityFromJson(
  Map<String, dynamic> json,
) =>
    SellingUnitEntity(
      id: json['id'] as String?,
      unitPrice: json['unitPrice'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      unit: json['unit'] == null
          ? null
          : UnitEntity.fromJson(
              json['unit'] as Map<String, dynamic>,
            ),
      discount: json['discount'] == null
          ? null
          : DiscountEntity.fromJson(
              json['discount'] as Map<String, dynamic>,
            ),
      productOffer: json['productOffer'] == null
          ? null
          : ProductOfferEntity.fromJson(
              json['productOffer'] as Map<String, dynamic>,
            ),
      isDefault: json['isDefault'] as bool?,
    );

Map<String, dynamic> _$SellingUnitEntityToJson(
  SellingUnitEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('unitPrice', instance.unitPrice);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('unit', instance.unit);

  writeNotNull('discount', instance.discount);

  writeNotNull('productOffer', instance.productOffer);

  writeNotNull('isDefault', instance.isDefault);

  return val;
}
