import 'package:unit/applications/data/models/unit_delete_data.dart';
import 'package:unit/applications/data/models/unit_form_data.dart';
import 'package:unit/domain/entities/unit_entity.dart';

import 'i_builder/i_unit_data_builder.dart';

class UnitDataBuilder implements IUnitDataBuilder {
  const UnitDataBuilder();

  @override
  UnitFormData? buildFormData({
    required UnitEntity? unitEntity,
    required String? measurementId,
  }) {
    if (unitEntity == null || measurementId == null || measurementId.isEmpty) {
      return null;
    }

    return UnitFormData(
      unitEntity: unitEntity,
      measurementId: measurementId,
    );
  }

  @override
  UnitDeleteData? buildDeleteData({
    required String? unitId,
    required String? measurementId,
  }) {
    if (unitId == null || measurementId == null || measurementId.isEmpty) {
      return null;
    }

    return UnitDeleteData(
      unitId: unitId,
      measurementId: measurementId,
    );
  }
}
