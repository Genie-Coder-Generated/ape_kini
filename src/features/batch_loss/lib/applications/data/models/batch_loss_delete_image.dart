import 'package:equatable/equatable.dart';

class BatchLossDeleteImage extends Equatable {
  final String? batchLossId;

  final String shopId;
  final String branchId;

  final String? imgUrl;

  const BatchLossDeleteImage(
      {this.batchLossId,
      required this.shopId,
      required this.branchId,
      this.imgUrl});

  @override
  List<Object?> get props => [batchLossId, shopId, branchId, imgUrl];
}
