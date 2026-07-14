import 'package:equatable/equatable.dart';

class ShiftListQuery extends Equatable {
  final String? riderId;

  const ShiftListQuery({
    this.riderId,
  });

  @override
  List<Object?> get props => [
        riderId,
      ];
}
