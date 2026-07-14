import 'package:measurement/data/models/measurement_model.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';

abstract class IMeasurementServiceFireStoreDataSource {
  Future<String?> saveMeasurement({
    required MeasurementModel measurement,
  });

  Future<bool> updateMeasurement({
    required MeasurementModel measurement,
  });

  Future<bool> deleteMeasurement({
    required String measurementId,
  });

  Future<MeasurementEntity?> getMeasurement({
    required String measurementId,
  });

  Future<List<MeasurementEntity>?> getAllMeasurements();
}
