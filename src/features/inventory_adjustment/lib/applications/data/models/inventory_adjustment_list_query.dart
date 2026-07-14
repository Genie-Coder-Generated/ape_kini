import 'package:equatable/equatable.dart';

class InventoryAdjustmentListQuery extends Equatable {
  final String? shopId;

  const InventoryAdjustmentListQuery({
    this.shopId,
  });

  @override
  List<Object?> get props => [
        shopId,
      ];
}
