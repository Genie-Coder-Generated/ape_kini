import 'package:equatable/equatable.dart';

class BatchLossQuery extends Equatable {
  final String? batchLossId;

  final String? shopId;
  final String? branchId;

  const BatchLossQuery({
    this.batchLossId,
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        batchLossId,
        shopId,
        branchId,
      ];
}
