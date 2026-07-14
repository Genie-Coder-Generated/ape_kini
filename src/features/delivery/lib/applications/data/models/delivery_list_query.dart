import 'package:equatable/equatable.dart';

class DeliveryListQuery extends Equatable {
  final String? shopId;
  final String? branchId;

  const DeliveryListQuery({
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        shopId,
        branchId,
      ];
}
