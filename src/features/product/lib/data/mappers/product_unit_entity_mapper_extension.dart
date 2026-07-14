import 'package:product/data/models/product_unit_model.dart';
import 'package:product/domain/entities/product_unit_entity.dart';

extension ProductUnitModelToEntity on ProductUnitModel {
  ProductUnitEntity toEntity() {
    return ProductUnitEntity(conversionFactor: conversionFactor, name: name);
  }
}

extension ProductUnitEntityToModel on ProductUnitEntity {
  ProductUnitModel toModel() {
    return ProductUnitModel(conversionFactor: conversionFactor, name: name);
  }
}
