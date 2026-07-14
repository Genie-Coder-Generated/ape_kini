import 'package:equatable/equatable.dart';

class UnitListQuery extends Equatable {
  final String? measurementId;

  const UnitListQuery({
    this.measurementId,
  });

  @override
  List<Object?> get props => [
        measurementId,
      ];
}
