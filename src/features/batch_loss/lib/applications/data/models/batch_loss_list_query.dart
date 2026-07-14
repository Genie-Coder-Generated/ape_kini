import 'package:equatable/equatable.dart';

class BatchLossListQuery extends Equatable {
  final String? shopId;
  final String? branchId;

  const BatchLossListQuery({
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        shopId,
        branchId,
      ];
}
