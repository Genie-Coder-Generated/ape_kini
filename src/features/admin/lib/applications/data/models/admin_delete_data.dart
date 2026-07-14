import 'package:equatable/equatable.dart';

class AdminDeleteData extends Equatable {
  final String adminId;

  final String? imgUrl;

  const AdminDeleteData({required this.adminId, this.imgUrl});

  @override
  List<Object?> get props => [adminId, imgUrl];
}
