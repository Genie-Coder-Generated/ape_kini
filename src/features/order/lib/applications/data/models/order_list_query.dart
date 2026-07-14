import 'package:equatable/equatable.dart';

class OrderListQuery extends Equatable {
  final String? shopId;
  final String? branchId;

  const OrderListQuery({
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        shopId,
        branchId,
      ];
}
