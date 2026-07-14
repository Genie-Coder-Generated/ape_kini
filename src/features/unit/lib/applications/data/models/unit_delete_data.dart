import 'package:equatable/equatable.dart';

class UnitDeleteData extends Equatable {
  final String unitId;

  final String measurementId;
  final String? imgUrl;

  const UnitDeleteData(
      {required this.unitId, required this.measurementId, this.imgUrl});

  @override
  List<Object?> get props => [unitId, measurementId, imgUrl];
}
