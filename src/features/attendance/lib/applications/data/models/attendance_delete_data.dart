import 'package:equatable/equatable.dart';

class AttendanceDeleteData extends Equatable {
  final String attendanceId;

  final String shopId;
  final String? imgUrl;

  const AttendanceDeleteData(
      {required this.attendanceId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [attendanceId, shopId, imgUrl];
}
