import 'package:equatable/equatable.dart';
import 'package:batch/domain/entities/batch_entity.dart';

class BatchFormData extends Equatable {
  final BatchEntity batchEntity;

  final String shopId;
  final String productId;

  const BatchFormData({
    required this.batchEntity,
    required this.shopId,
    required this.productId,
  });

  @override
  List<Object?> get props => [
        batchEntity,
        shopId,
        productId,
      ];
}
