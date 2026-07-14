import 'package:equatable/equatable.dart';

class StaffDeleteData extends Equatable {
  final String staffId;

  final String shopId;
  final String? imgUrl;

  const StaffDeleteData(
      {required this.staffId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [staffId, shopId, imgUrl];
}
