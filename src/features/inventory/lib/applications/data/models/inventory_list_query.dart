import 'package:equatable/equatable.dart';

class InventoryListQuery extends Equatable {
  final String? shopId;
  final String? branchId;

  const InventoryListQuery({
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        shopId,
        branchId,
      ];
}
