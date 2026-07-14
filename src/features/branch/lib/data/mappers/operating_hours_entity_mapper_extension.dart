import 'package:branch/data/models/operating_hours_model.dart';
import 'package:branch/domain/entities/operating_hours_entity.dart';

extension OperatingHoursModelToEntity on OperatingHoursModel {
  OperatingHoursEntity toEntity() {
    return OperatingHoursEntity(
        day: day, openTime: openTime, closeTime: closeTime, isClosed: isClosed);
  }
}

extension OperatingHoursEntityToModel on OperatingHoursEntity {
  OperatingHoursModel toModel() {
    return OperatingHoursModel(
        day: day, openTime: openTime, closeTime: closeTime, isClosed: isClosed);
  }
}
