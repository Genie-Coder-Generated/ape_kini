import 'package:equatable/equatable.dart';

class RiderDeleteImage extends Equatable {
  final String? riderId;

  final String? imgUrl;

  const RiderDeleteImage({this.riderId, this.imgUrl});

  @override
  List<Object?> get props => [riderId, imgUrl];
}
