import 'package:equatable/equatable.dart';

class BatchQuery extends Equatable {
  final String? batchId;

  final String? shopId;
  final String? productId;

  const BatchQuery({
    this.batchId,
    this.shopId,
    this.productId,
  });

  @override
  List<Object?> get props => [
        batchId,
        shopId,
        productId,
      ];
}
