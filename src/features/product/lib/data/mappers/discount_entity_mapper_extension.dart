import 'package:product/data/models/discount_model.dart';
import 'package:product/domain/entities/discount_entity.dart';

extension DiscountModelToEntity on DiscountModel {
  DiscountEntity toEntity() {
    return DiscountEntity(
        discountAmount: discountAmount,
        discountedPrice: discountedPrice,
        minUnits: minUnits,
        discountType: discountType);
  }
}

extension DiscountEntityToModel on DiscountEntity {
  DiscountModel toModel() {
    return DiscountModel(
        discountAmount: discountAmount,
        discountedPrice: discountedPrice,
        minUnits: minUnits,
        discountType: discountType);
  }
}
