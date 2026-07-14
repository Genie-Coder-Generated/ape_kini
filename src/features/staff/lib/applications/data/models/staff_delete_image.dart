import 'package:equatable/equatable.dart';

class StaffDeleteImage extends Equatable {
  final String? staffId;

  final String shopId;

  final String? imgUrl;

  const StaffDeleteImage({this.staffId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [staffId, shopId, imgUrl];
}
