import 'package:equatable/equatable.dart';

class BranchDeleteData extends Equatable {
  final String branchId;

  final String shopId;
  final String? imgUrl;

  const BranchDeleteData(
      {required this.branchId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [branchId, shopId, imgUrl];
}
