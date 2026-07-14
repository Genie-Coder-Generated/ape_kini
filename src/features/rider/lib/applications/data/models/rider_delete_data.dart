import 'package:equatable/equatable.dart';

class RiderDeleteData extends Equatable {
  final String riderId;

  final String? imgUrl;

  const RiderDeleteData({required this.riderId, this.imgUrl});

  @override
  List<Object?> get props => [riderId, imgUrl];
}
