import 'package:equatable/equatable.dart';

class ShiftDeleteData extends Equatable {
  final String shiftId;

  final String riderId;
  final String? imgUrl;

  const ShiftDeleteData(
      {required this.shiftId, required this.riderId, this.imgUrl});

  @override
  List<Object?> get props => [shiftId, riderId, imgUrl];
}
