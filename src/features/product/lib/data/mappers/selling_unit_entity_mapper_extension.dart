import 'package:product/data/models/selling_unit_model.dart';
import 'package:product/domain/entities/selling_unit_entity.dart';

extension SellingUnitModelToEntity on SellingUnitModel {
  SellingUnitEntity toEntity() {
    return SellingUnitEntity(
        id: id,
        unitPrice: unitPrice,
        createdAt: createdAt,
        updatedAt: updatedAt,
        unit: unit,
        discount: discount,
        productOffer: productOffer,
        isDefault: isDefault);
  }
}

extension SellingUnitEntityToModel on SellingUnitEntity {
  SellingUnitModel toModel() {
    return SellingUnitModel(
        id: id,
        unitPrice: unitPrice,
        createdAt: createdAt,
        updatedAt: updatedAt,
        unit: unit,
        discount: discount,
        productOffer: productOffer,
        isDefault: isDefault);
  }
}
