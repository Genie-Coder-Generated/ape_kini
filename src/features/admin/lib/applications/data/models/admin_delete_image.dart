import 'package:equatable/equatable.dart';

class AdminDeleteImage extends Equatable {
  final String? adminId;

  final String? imgUrl;

  const AdminDeleteImage({this.adminId, this.imgUrl});

  @override
  List<Object?> get props => [adminId, imgUrl];
}
