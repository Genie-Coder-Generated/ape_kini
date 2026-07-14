import 'package:measurement/data/models/measurement_model.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';

extension MeasurementModelToEntity on MeasurementModel {
  MeasurementEntity toEntity() {
    return MeasurementEntity(
        id: id,
        baseUnit: baseUnit,
        createdAt: createdAt,
        updatedAt: updatedAt,
        name: name,
        description: description);
  }
}

extension MeasurementEntityToModel on MeasurementEntity {
  MeasurementModel toModel() {
    return MeasurementModel(
        id: id,
        baseUnit: baseUnit,
        createdAt: createdAt,
        updatedAt: updatedAt,
        name: name,
        description: description);
  }
}
