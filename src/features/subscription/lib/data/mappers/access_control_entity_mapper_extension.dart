import 'package:subscription/data/models/access_control_model.dart';
import 'package:subscription/domain/entities/access_control_entity.dart';

extension AccessControlModelToEntity on AccessControlModel {
  AccessControlEntity toEntity() {
    return AccessControlEntity(
        readOnlyInGrace: readOnlyInGrace, allowExport: allowExport);
  }
}

extension AccessControlEntityToModel on AccessControlEntity {
  AccessControlModel toModel() {
    return AccessControlModel(
        readOnlyInGrace: readOnlyInGrace, allowExport: allowExport);
  }
}
