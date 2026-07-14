import 'package:equatable/equatable.dart';

class BatchLossDeleteData extends Equatable {
  final String batchLossId;

  final String shopId;
  final String branchId;
  final String? imgUrl;

  const BatchLossDeleteData(
      {required this.batchLossId,
      required this.shopId,
      required this.branchId,
      this.imgUrl});

  @override
  List<Object?> get props => [batchLossId, shopId, branchId, imgUrl];
}
