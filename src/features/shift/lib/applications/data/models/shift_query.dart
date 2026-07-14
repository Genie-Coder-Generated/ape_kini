import 'package:equatable/equatable.dart';

class ShiftQuery extends Equatable {
  final String? shiftId;

  final String? riderId;

  const ShiftQuery({
    this.shiftId,
    this.riderId,
  });

  @override
  List<Object?> get props => [
        shiftId,
        riderId,
      ];
}
