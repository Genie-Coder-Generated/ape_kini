import 'package:equatable/equatable.dart';

class UnitQuery extends Equatable {
  final String? unitId;

  final String? measurementId;

  const UnitQuery({
    this.unitId,
    this.measurementId,
  });

  @override
  List<Object?> get props => [
        unitId,
        measurementId,
      ];
}
