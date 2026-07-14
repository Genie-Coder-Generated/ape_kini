import 'package:equatable/equatable.dart';

class MeasurementDeleteData extends Equatable {
  final String measurementId;

  final String? imgUrl;

  const MeasurementDeleteData({required this.measurementId, this.imgUrl});

  @override
  List<Object?> get props => [measurementId, imgUrl];
}
