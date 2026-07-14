import 'package:equatable/equatable.dart';

class BatchDeleteData extends Equatable {
  final String batchId;

  final String shopId;
  final String productId;
  final String? imgUrl;

  const BatchDeleteData(
      {required this.batchId,
      required this.shopId,
      required this.productId,
      this.imgUrl});

  @override
  List<Object?> get props => [batchId, shopId, productId, imgUrl];
}
