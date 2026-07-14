import 'package:unit/data/models/unit_model.dart';
import 'package:unit/domain/entities/unit_entity.dart';

extension UnitModelToEntity on UnitModel {
  UnitEntity toEntity() {
    return UnitEntity(
        unitId: unitId,
        unitName: unitName,
        shortName: shortName,
        conversionFactor: conversionFactor,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}

extension UnitEntityToModel on UnitEntity {
  UnitModel toModel() {
    return UnitModel(
        unitId: unitId,
        unitName: unitName,
        shortName: shortName,
        conversionFactor: conversionFactor,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}
