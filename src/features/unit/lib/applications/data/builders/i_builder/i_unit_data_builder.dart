import 'package:unit/applications/data/models/unit_delete_data.dart';
import 'package:unit/applications/data/models/unit_form_data.dart';
import 'package:unit/domain/entities/unit_entity.dart';

abstract class IUnitDataBuilder {
  /// Builds form data for saving or updating
  UnitFormData? buildFormData({
    required UnitEntity? unitEntity,
    required String? measurementId,
  });

  /// Builds delete request data
  UnitDeleteData? buildDeleteData({
    required String? unitId,
    required String? measurementId,
  });
}
