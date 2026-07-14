import 'package:equatable/equatable.dart';
import 'package:shift/domain/entities/shift_entity.dart';

class ShiftFormData extends Equatable {
  final ShiftEntity shiftEntity;

  final String riderId;

  const ShiftFormData({
    required this.shiftEntity,
    required this.riderId,
  });

  @override
  List<Object?> get props => [
        shiftEntity,
        riderId,
      ];
}
