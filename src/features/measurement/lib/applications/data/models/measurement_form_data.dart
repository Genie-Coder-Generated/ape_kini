import 'package:equatable/equatable.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';

class MeasurementFormData extends Equatable {
  final MeasurementEntity measurementEntity;

  const MeasurementFormData({
    required this.measurementEntity,
  });

  @override
  List<Object?> get props => [
        measurementEntity,
      ];
}
