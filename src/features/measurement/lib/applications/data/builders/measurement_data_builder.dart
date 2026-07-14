import 'package:measurement/applications/data/models/measurement_delete_data.dart';
import 'package:measurement/applications/data/models/measurement_form_data.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';

import 'i_builder/i_measurement_data_builder.dart';

class MeasurementDataBuilder implements IMeasurementDataBuilder {
  const MeasurementDataBuilder();

  @override
  MeasurementFormData? buildFormData({
    required MeasurementEntity? measurementEntity,
  }) {
    if (measurementEntity == null) {
      return null;
    }

    return MeasurementFormData(
      measurementEntity: measurementEntity,
    );
  }

  @override
  MeasurementDeleteData? buildDeleteData({
    required String? measurementId,
  }) {
    if (measurementId == null) {
      return null;
    }

    return MeasurementDeleteData(
      measurementId: measurementId,
    );
  }
}
