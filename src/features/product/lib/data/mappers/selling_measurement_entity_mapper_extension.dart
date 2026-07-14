import 'package:product/data/models/selling_measurement_model.dart';
import 'package:product/domain/entities/selling_measurement_entity.dart';

extension SellingMeasurementModelToEntity on SellingMeasurementModel {
  SellingMeasurementEntity toEntity() {
    return SellingMeasurementEntity(
        sellingUnits: sellingUnits,
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        name: name,
        description: description,
        defaultUnitId: defaultUnitId,
        baseUnitId: baseUnitId);
  }
}

extension SellingMeasurementEntityToModel on SellingMeasurementEntity {
  SellingMeasurementModel toModel() {
    return SellingMeasurementModel(
        sellingUnits: sellingUnits,
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        name: name,
        description: description,
        defaultUnitId: defaultUnitId,
        baseUnitId: baseUnitId);
  }
}
