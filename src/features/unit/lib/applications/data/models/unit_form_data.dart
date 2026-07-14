import 'package:equatable/equatable.dart';
import 'package:unit/domain/entities/unit_entity.dart';

class UnitFormData extends Equatable {
  final UnitEntity unitEntity;

  final String measurementId;

  const UnitFormData({
    required this.unitEntity,
    required this.measurementId,
  });

  @override
  List<Object?> get props => [
        unitEntity,
        measurementId,
      ];
}
