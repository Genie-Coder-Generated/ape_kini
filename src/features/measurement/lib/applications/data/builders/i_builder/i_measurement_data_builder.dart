import 'package:measurement/applications/data/models/measurement_delete_data.dart';
import 'package:measurement/applications/data/models/measurement_form_data.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';

abstract class IMeasurementDataBuilder {
  /// Builds form data for saving or updating
  MeasurementFormData? buildFormData({
    required MeasurementEntity? measurementEntity,
  });

  /// Builds delete request data
  MeasurementDeleteData? buildDeleteData({
    required String? measurementId,
  });
}
