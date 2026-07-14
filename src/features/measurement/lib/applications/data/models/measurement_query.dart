import 'package:equatable/equatable.dart';

class MeasurementQuery extends Equatable {
  final String? measurementId;

  const MeasurementQuery({
    this.measurementId,
  });

  @override
  List<Object?> get props => [
        measurementId,
      ];
}
